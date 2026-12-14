import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class EventEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _allowedMimeTypes = {'image/jpeg', 'image/png', 'image/webp'};
  static const _maxPhotoBytes = 2 * 1024 * 1024;

  Future<UserProfile> _requireOrganiser(Session session, String userId) async {
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (profile == null ||
        (profile.role != 'organiser' && profile.role != 'admin')) {
      throw Exception('Organiser or admin role required.');
    }
    return profile;
  }

  Future<EventSummary> _summarize(
    Session session,
    Event event,
    String userId,
  ) async {
    final rsvps = await Rsvp.db.find(
      session,
      where: (t) => t.eventId.equals(event.id!),
    );
    final going = rsvps.where((r) => r.status == 'going').length;
    final waitlisted = rsvps.where((r) => r.status == 'waitlisted').length;
    final mine = rsvps.where((r) => r.userId == userId).firstOrNull;
    return EventSummary(
      event: event,
      goingCount: going,
      waitlistedCount: waitlisted,
      myStatus: mine?.status,
    );
  }

  Future<Event> create(
    Session session,
    String title,
    String description,
    String venueZone,
    DateTime startsAt,
    DateTime endsAt,
    int capacity, {
    String? photoMimeType,
    ByteData? photoBytes,
  }) async {
    final userId = ProfileEndpoint.requireUserId(session);
    await _requireOrganiser(session, userId);

    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 140) {
      throw Exception('Title must be between 1 and 140 characters.');
    }
    if (capacity <= 0) {
      throw Exception('Capacity must be greater than 0.');
    }
    if (!endsAt.isAfter(startsAt)) {
      throw Exception('End time must be after start time.');
    }
    if (photoBytes != null) {
      if (photoMimeType == null || !_allowedMimeTypes.contains(photoMimeType)) {
        throw Exception('Photo must be JPEG, PNG, or WebP.');
      }
      if (photoBytes.lengthInBytes <= 0 ||
          photoBytes.lengthInBytes > _maxPhotoBytes) {
        throw Exception('Photo must be 2 MB or smaller.');
      }
    }

    final created = await Event.db.insertRow(
      session,
      Event(
        organiserId: userId,
        title: cleanTitle,
        description: description.trim(),
        venueZone: venueZone.trim(),
        startsAt: startsAt.toUtc(),
        endsAt: endsAt.toUtc(),
        capacity: capacity,
        photoMimeType: photoMimeType,
        photoBytes: photoBytes,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    final reminderAt = created.startsAt.subtract(const Duration(hours: 1));
    final now = DateTime.now().toUtc();
    await session.serverpod.futureCalls
        .callAtTime(
          reminderAt.isAfter(now) ? reminderAt : now.add(const Duration(seconds: 1)),
          identifier: 'event_reminder_${created.id}',
        )
        .eventReminderCall
        .invoke(EventReminderPayload(eventId: created.id!));

    return created;
  }

  Future<List<EventSummary>> listUpcoming(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final now = DateTime.now().toUtc();
    final events = await Event.db.find(
      session,
      where: (t) => t.endsAt > now,
      orderBy: (t) => t.startsAt,
    );
    final result = <EventSummary>[];
    for (final e in events) {
      result.add(await _summarize(session, e, userId));
    }
    return result;
  }

  Future<List<EventSummary>> myRsvps(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final rsvps = await Rsvp.db.find(
      session,
      where: (t) =>
          t.userId.equals(userId) &
          (t.status.equals('going') | t.status.equals('waitlisted')),
    );
    if (rsvps.isEmpty) return [];
    final eventIds = rsvps.map((r) => r.eventId).toSet();
    final events = await Event.db.find(
      session,
      where: (t) => t.id.inSet(eventIds),
      orderBy: (t) => t.startsAt,
    );
    final result = <EventSummary>[];
    for (final e in events) {
      result.add(await _summarize(session, e, userId));
    }
    return result;
  }

  Future<Rsvp> rsvp(Session session, int eventId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    return session.db.transaction((transaction) async {
      final event = await Event.db.findById(
        session,
        eventId,
        transaction: transaction,
      );
      if (event == null) {
        throw Exception('Event not found.');
      }
      if (!event.endsAt.isAfter(DateTime.now().toUtc())) {
        throw Exception('Cannot RSVP to a past event.');
      }

      final existing = await Rsvp.db.findFirstRow(
        session,
        where: (t) => t.eventId.equals(eventId) & t.userId.equals(userId),
        transaction: transaction,
      );
      if (existing != null &&
          (existing.status == 'going' || existing.status == 'waitlisted')) {
        throw Exception('You have already RSVPed to this event.');
      }

      final goingCount = await Rsvp.db.count(
        session,
        where: (t) => t.eventId.equals(eventId) & t.status.equals('going'),
        transaction: transaction,
      );
      final newStatus = goingCount < event.capacity ? 'going' : 'waitlisted';
      final now = DateTime.now().toUtc();

      if (existing != null) {
        existing.status = newStatus;
        existing.updatedAt = now;
        return Rsvp.db.updateRow(session, existing, transaction: transaction);
      }

      return Rsvp.db.insertRow(
        session,
        Rsvp(
          eventId: eventId,
          userId: userId,
          status: newStatus,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });
  }

  Future<Rsvp> cancelRsvp(Session session, int eventId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    return session.db.transaction((transaction) async {
      final existing = await Rsvp.db.findFirstRow(
        session,
        where: (t) => t.eventId.equals(eventId) & t.userId.equals(userId),
        transaction: transaction,
      );
      if (existing == null || existing.status == 'cancelled') {
        throw Exception('No active RSVP to cancel.');
      }

      final wasGoing = existing.status == 'going';
      final now = DateTime.now().toUtc();
      existing.status = 'cancelled';
      existing.updatedAt = now;
      final cancelled = await Rsvp.db.updateRow(
        session,
        existing,
        transaction: transaction,
      );

      if (wasGoing) {
        final nextWaitlisted = await Rsvp.db.findFirstRow(
          session,
          where: (t) =>
              t.eventId.equals(eventId) & t.status.equals('waitlisted'),
          orderBy: (t) => t.createdAt,
          transaction: transaction,
        );
        if (nextWaitlisted != null) {
          nextWaitlisted.status = 'going';
          nextWaitlisted.updatedAt = now;
          await Rsvp.db.updateRow(
            session,
            nextWaitlisted,
            transaction: transaction,
          );
        }
      }

      return cancelled;
    });
  }

  Future<List<Rsvp>> attendees(Session session, int eventId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final event = await Event.db.findById(session, eventId);
    if (event == null) {
      throw Exception('Event not found.');
    }
    if (event.organiserId != userId) {
      throw Exception('Only the event organiser can view the attendee list.');
    }
    return Rsvp.db.find(
      session,
      where: (t) => t.eventId.equals(eventId) & t.status.notEquals('cancelled'),
      orderBy: (t) => t.createdAt,
    );
  }

  Future<List<EventReminder>> listReminders(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    return EventReminder.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.dismissed.equals(false),
      orderByList: (t) => [t.dueAt.desc()],
    );
  }

  Future<bool> dismissReminder(Session session, int reminderId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final rem = await EventReminder.db.findById(session, reminderId);
    if (rem == null || rem.userId != userId) {
      throw Exception('Reminder not found.');
    }
    rem.dismissed = true;
    await EventReminder.db.updateRow(session, rem);
    return true;
  }
}
