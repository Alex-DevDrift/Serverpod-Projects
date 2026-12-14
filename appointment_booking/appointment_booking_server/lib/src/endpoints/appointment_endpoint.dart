import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class AppointmentEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  DateTime _parseYmd(String dateYmd) {
    final parts = dateYmd.split('-');
    if (parts.length != 3) {
      throw Exception('Date must be YYYY-MM-DD.');
    }
    return DateTime.utc(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  Future<List<TimeSlot>> slots(
    Session session,
    int providerId,
    String dateYmd,
  ) async {
    final day = _parseYmd(dateYmd);
    final rules = await AvailabilityRule.db.find(
      session,
      where: (t) =>
          t.providerId.equals(providerId) & t.weekday.equals(day.weekday),
    );
    if (rules.isEmpty) return [];

    final dayEnd = day.add(const Duration(days: 1));
    final booked = await Appointment.db.find(
      session,
      where: (t) =>
          t.providerId.equals(providerId) &
          t.status.equals('booked') &
          (t.startsAt < dayEnd) &
          (t.endsAt > day),
    );

    final now = DateTime.now().toUtc();
    final result = <TimeSlot>[];
    for (final rule in rules) {
      var cursorMin = rule.startMinute;
      while (cursorMin + rule.slotMinutes <= rule.endMinute) {
        final s = day.add(Duration(minutes: cursorMin));
        final e = s.add(Duration(minutes: rule.slotMinutes));
        final overlaps = booked.any(
          (b) => s.isBefore(b.endsAt) && e.isAfter(b.startsAt),
        );
        result.add(
          TimeSlot(
            startsAt: s,
            endsAt: e,
            available: s.isAfter(now) && !overlaps,
          ),
        );
        cursorMin += rule.slotMinutes;
      }
    }
    result.sort((a, b) => a.startsAt.compareTo(b.startsAt));
    return result;
  }

  Future<void> _ensureSlotValidAndFree(
    Session session,
    int providerId,
    DateTime startsAtUtc,
    DateTime endsAtUtc,
    Transaction transaction, {
    int? ignoreAppointmentId,
  }) async {
    final now = DateTime.now().toUtc();
    if (!startsAtUtc.isAfter(now)) {
      throw Exception('Cannot book a slot in the past.');
    }
    if (!endsAtUtc.isAfter(startsAtUtc)) {
      throw Exception('End time must be after start time.');
    }

    final rules = await AvailabilityRule.db.find(
      session,
      where: (t) =>
          t.providerId.equals(providerId) &
          t.weekday.equals(startsAtUtc.weekday),
      transaction: transaction,
    );
    final startMin = startsAtUtc.hour * 60 + startsAtUtc.minute;
    final endMin = endsAtUtc.hour * 60 + endsAtUtc.minute;
    final matchesRule = rules.any(
      (r) =>
          startMin >= r.startMinute &&
          endMin <= r.endMinute &&
          (endMin - startMin) == r.slotMinutes,
    );
    if (!matchesRule) {
      throw Exception('Requested time does not match provider availability.');
    }

    final conflicts = await Appointment.db.find(
      session,
      where: (t) =>
          t.providerId.equals(providerId) &
          t.status.equals('booked') &
          (t.startsAt < endsAtUtc) &
          (t.endsAt > startsAtUtc),
      transaction: transaction,
    );
    final hasConflict = conflicts.any((c) => c.id != ignoreAppointmentId);
    if (hasConflict) {
      throw Exception('This time slot is already booked.');
    }
  }

  Future<Appointment> book(
    Session session,
    int providerId,
    DateTime startsAt,
    DateTime endsAt, {
    String notes = '',
  }) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final startsUtc = startsAt.toUtc();
    final endsUtc = endsAt.toUtc();

    final created = await session.db.transaction((transaction) async {
      await _ensureSlotValidAndFree(
        session,
        providerId,
        startsUtc,
        endsUtc,
        transaction,
      );
      final now = DateTime.now().toUtc();
      return Appointment.db.insertRow(
        session,
        Appointment(
          providerId: providerId,
          userId: userId,
          startsAt: startsUtc,
          endsAt: endsUtc,
          status: 'booked',
          notes: notes.trim(),
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });

    final reminderAt = created.startsAt.subtract(const Duration(minutes: 30));
    final now = DateTime.now().toUtc();
    await session.serverpod.futureCalls
        .callAtTime(
          reminderAt.isAfter(now) ? reminderAt : now.add(const Duration(seconds: 1)),
          identifier: 'appt_reminder_${created.id}',
        )
        .appointmentReminderCall
        .invoke(AppointmentReminderPayload(appointmentId: created.id!));

    return created;
  }

  Future<Appointment> cancel(Session session, int appointmentId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final appt = await Appointment.db.findById(session, appointmentId);
    if (appt == null) {
      throw Exception('Appointment not found.');
    }
    final provider = await Provider.db.findById(session, appt.providerId);
    if (appt.userId != userId && provider?.userId != userId) {
      throw Exception('Access denied.');
    }
    appt.status = 'cancelled';
    appt.updatedAt = DateTime.now().toUtc();
    return Appointment.db.updateRow(session, appt);
  }

  Future<Appointment> reschedule(
    Session session,
    int appointmentId,
    DateTime newStartsAt,
    DateTime newEndsAt,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final startsUtc = newStartsAt.toUtc();
    final endsUtc = newEndsAt.toUtc();

    return session.db.transaction((transaction) async {
      final appt = await Appointment.db.findById(
        session,
        appointmentId,
        transaction: transaction,
      );
      if (appt == null || appt.userId != userId) {
        throw Exception('Appointment not found.');
      }
      if (appt.status != 'booked') {
        throw Exception('Only booked appointments can be rescheduled.');
      }
      await _ensureSlotValidAndFree(
        session,
        appt.providerId,
        startsUtc,
        endsUtc,
        transaction,
        ignoreAppointmentId: appt.id,
      );
      appt.startsAt = startsUtc;
      appt.endsAt = endsUtc;
      appt.updatedAt = DateTime.now().toUtc();
      return Appointment.db.updateRow(session, appt, transaction: transaction);
    });
  }

  Future<List<Appointment>> myAppointments(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    return Appointment.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.startsAt,
    );
  }

  Future<List<Appointment>> providerSchedule(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final provider = await Provider.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (provider == null) return [];
    return Appointment.db.find(
      session,
      where: (t) => t.providerId.equals(provider.id!),
      orderBy: (t) => t.startsAt,
    );
  }

  Future<List<AppointmentReminder>> listReminders(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    return AppointmentReminder.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.dismissed.equals(false),
      orderByList: (t) => [t.dueAt.desc()],
    );
  }

  Future<bool> dismissReminder(Session session, int reminderId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final rem = await AppointmentReminder.db.findById(session, reminderId);
    if (rem == null || rem.userId != userId) {
      throw Exception('Reminder not found.');
    }
    rem.dismissed = true;
    await AppointmentReminder.db.updateRow(session, rem);
    return true;
  }
}
