import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Creates in-app reminders for all 'going' attendees before an event starts.
class EventReminderCall extends FutureCall<EventReminderPayload> {
  @override
  Future<void> invoke(Session session, EventReminderPayload? object) async {
    if (object == null) return;
    final event = await Event.db.findById(session, object.eventId);
    if (event == null) return;

    final goingRsvps = await Rsvp.db.find(
      session,
      where: (t) => t.eventId.equals(event.id!) & t.status.equals('going'),
    );
    final now = DateTime.now().toUtc();
    for (final rsvp in goingRsvps) {
      await EventReminder.db.insertRow(
        session,
        EventReminder(
          eventId: event.id!,
          userId: rsvp.userId,
          eventTitle: event.title,
          message: 'Upcoming event "${event.title}" at ${event.venueZone}',
          dueAt: now,
          dismissed: false,
        ),
      );
    }
  }
}
