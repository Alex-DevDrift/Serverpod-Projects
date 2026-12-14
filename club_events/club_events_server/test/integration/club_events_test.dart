import 'package:club_events_server/src/future_calls/event_reminder_call.dart';
import 'package:club_events_server/src/generated/protocol.dart';
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Event and Profile endpoints', (sessionBuilder, endpoints) {
    final organiser = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('org-101', {}),
    );
    final member1 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('mem-102', {}),
    );
    final member2 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('mem-103', {}),
    );

    test('capacity, waitlist promotion on cancel, double RSVP rejection, and past event filtering', () async {
      await endpoints.profile.updateProfile(
        organiser,
        'Organiser 101',
        role: 'organiser',
      );
      await endpoints.profile.getProfile(member1);

      // Non-organiser cannot create event.
      final futureStart = DateTime.now().toUtc().add(const Duration(hours: 3));
      final futureEnd = futureStart.add(const Duration(hours: 2));
      await expectLater(
        endpoints.event.create(
          member1,
          'Unauthorized Event',
          'Desc',
          'Auditorium',
          futureStart,
          futureEnd,
          10,
        ),
        throwsException,
      );

      final event = await endpoints.event.create(
        organiser,
        'Dart Workshop',
        'Hands-on Serverpod',
        'Lab 2',
        futureStart,
        futureEnd,
        1,
      );

      // Member 1 RSVPs -> going. Double RSVP rejected.
      final r1 = await endpoints.event.rsvp(member1, event.id!);
      expect(r1.status, 'going');
      await expectLater(
        endpoints.event.rsvp(member1, event.id!),
        throwsException,
      );

      // Member 2 RSVPs when full -> waitlisted.
      final r2 = await endpoints.event.rsvp(member2, event.id!);
      expect(r2.status, 'waitlisted');

      // Member 1 cancels -> Member 2 is automatically promoted to going.
      await endpoints.event.cancelRsvp(member1, event.id!);
      final attendeeList = await endpoints.event.attendees(organiser, event.id!);
      expect(attendeeList.length, 1);
      expect(attendeeList.first.userId, 'mem-103');
      expect(attendeeList.first.status, 'going');

      // Past event leaves upcoming list.
      final pastStart = DateTime.now().toUtc().subtract(const Duration(hours: 4));
      final pastEnd = pastStart.add(const Duration(hours: 1));
      await endpoints.event.create(
        organiser,
        'Past Meetup',
        'Already ended',
        'Hall A',
        pastStart,
        pastEnd,
        20,
      );
      final upcoming = await endpoints.event.listUpcoming(member2);
      expect(upcoming.length, 1);
      expect(upcoming.first.event.id, event.id);

      // Reminder call creates in-app reminder for going attendee (member2).
      final session = organiser.build();
      try {
        await EventReminderCall().invoke(
          session,
          EventReminderPayload(eventId: event.id!),
        );
      } finally {
        await session.close();
      }
      final reminders = await endpoints.event.listReminders(member2);
      expect(reminders.length, 1);
      expect(reminders.first.eventId, event.id);
    });
  });
}
