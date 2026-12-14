import 'package:appointment_booking_server/src/future_calls/appointment_reminder_call.dart';
import 'package:appointment_booking_server/src/generated/protocol.dart';
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Provider and Appointment endpoints', (sessionBuilder, endpoints) {
    final providerSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('prov-101', {}),
    );
    final user1 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('user-102', {}),
    );
    final user2 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('user-103', {}),
    );

    test('concurrent booking clash prevented, cancel frees slot, past slot rejected', () async {
      final prov = await endpoints.provider.upsertProvider(
        providerSession,
        'Advisor 101',
        'Academic Advising',
        'Room 202',
      );

      final tomorrow = DateTime.now().toUtc().add(const Duration(days: 2));
      final dateYmd =
          '${tomorrow.year.toString().padLeft(4, '0')}-${tomorrow.month.toString().padLeft(2, '0')}-${tomorrow.day.toString().padLeft(2, '0')}';

      // 09:00 - 11:00 UTC in 30-min slots on tomorrow's weekday.
      await endpoints.provider.addAvailabilityRule(
        providerSession,
        tomorrow.weekday,
        9 * 60,
        11 * 60,
        30,
      );

      final slots = await endpoints.appointment.slots(user1, prov.id!, dateYmd);
      expect(slots.length, 4);
      expect(slots.every((s) => s.available), isTrue);

      final firstSlot = slots.first;

      // Past slot is rejected.
      final pastStart = DateTime.now().toUtc().subtract(const Duration(hours: 2));
      await expectLater(
        endpoints.appointment.book(
          user1,
          prov.id!,
          pastStart,
          pastStart.add(const Duration(minutes: 30)),
          notes: '',
        ),
        throwsException,
      );

      // Concurrent booking: only 1 succeeds, the other fails.
      final results = await Future.wait<Object?>([
        endpoints.appointment
            .book(user1, prov.id!, firstSlot.startsAt, firstSlot.endsAt, notes: '')
            .then<Object?>((v) => v)
            .catchError((e) => e),
        endpoints.appointment
            .book(user2, prov.id!, firstSlot.startsAt, firstSlot.endsAt, notes: '')
            .then<Object?>((v) => v)
            .catchError((e) => e),
      ]);
      final successes = results.whereType<Appointment>().toList();
      final failures = results.where((r) => r is! Appointment).toList();
      expect(successes.length, 1);
      expect(failures.length, 1);

      final bookedAppt = successes.first;

      // Cancel frees the slot so user2 can now book it.
      final actor = bookedAppt.userId == 'user-102' ? user1 : user2;
      final other = bookedAppt.userId == 'user-102' ? user2 : user1;
      await endpoints.appointment.cancel(actor, bookedAppt.id!);

      final rebooked = await endpoints.appointment.book(
        other,
        prov.id!,
        firstSlot.startsAt,
        firstSlot.endsAt,
        notes: '',
      );
      expect(rebooked.status, 'booked');

      // Reminder call creates in-app reminder.
      final session = providerSession.build();
      try {
        await AppointmentReminderCall().invoke(
          session,
          AppointmentReminderPayload(appointmentId: rebooked.id!),
        );
      } finally {
        await session.close();
      }
      final reminders = await endpoints.appointment.listReminders(other);
      expect(reminders.length, 1);
    });
  });
}
