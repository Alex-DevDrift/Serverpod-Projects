import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../../lib/src/future_calls/class_reminder_call.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given TimetableEndpoint', (sessionBuilder, endpoints) {
    final userAId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final userBId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final userASession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userAId.toString(),
        <Scope>{},
      ),
    );
    final userBSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userBId.toString(),
        <Scope>{},
      ),
    );

    test('overlaps flagged, today view correct, and owner isolation enforced', () async {
      final table = await endpoints.timetable.getOrCreateDefaultTimetable(
        userASession,
      );

      final first = await endpoints.timetable.addEntry(
        userASession,
        timetableId: table.id!,
        subject: 'Algorithms',
        location: 'Hall B',
        dayOfWeek: 1,
        startMinutes: 9 * 60,
        endMinutes: 10 * 60,
        reminderMinutesBefore: 15,
        allowOverlap: false,
      );
      expect(first.hasOverlap, isFalse);

      // Clash with allowOverlap: false is rejected.
      await expectLater(
        endpoints.timetable.addEntry(
          userASession,
          timetableId: table.id!,
          subject: 'Systems Lab',
          location: 'Lab 2',
          dayOfWeek: 1,
          startMinutes: 9 * 60 + 30,
          endMinutes: 10 * 60 + 30,
          reminderMinutesBefore: 10,
          allowOverlap: false,
        ),
        throwsArgumentError,
      );

      // Clash with allowOverlap: true flags the overlap.
      final flagged = await endpoints.timetable.addEntry(
        userASession,
        timetableId: table.id!,
        subject: 'Systems Lab',
        location: 'Lab 2',
        dayOfWeek: 1,
        startMinutes: 9 * 60 + 30,
        endMinutes: 10 * 60 + 30,
        reminderMinutesBefore: 10,
        allowOverlap: true,
      );
      expect(flagged.hasOverlap, isTrue);
      expect(flagged.overlappingSubjects, contains('Algorithms'));

      // Today view returns only entries for the specified day.
      final monday = await endpoints.timetable.listToday(
        userASession,
        table.id!,
        dayOfWeek: 1,
      );
      expect(monday.length, 2);

      final tuesday = await endpoints.timetable.listToday(
        userASession,
        table.id!,
        dayOfWeek: 2,
      );
      expect(tuesday, isEmpty);

      // Reminder fires once.
      final internalSession = sessionBuilder.build();
      await ClassReminderCall().invoke(internalSession, first.entry);
      final dueAfterFirst = await endpoints.timetable.listDueReminders(
        userASession,
        table.id!,
      );
      expect(dueAfterFirst.length, 1);
      final firstSentAt = dueAfterFirst.first.reminderSentAt;

      await ClassReminderCall().invoke(internalSession, first.entry);
      final dueAfterSecond = await endpoints.timetable.listDueReminders(
        userASession,
        table.id!,
      );
      expect(dueAfterSecond.first.reminderSentAt, firstSentAt);

      // User B cannot read or delete User A's timetable.
      await expectLater(
        endpoints.timetable.listWeek(userBSession, table.id!),
        throwsException,
      );
      await expectLater(
        endpoints.timetable.deleteEntry(userBSession, first.entry.id!),
        throwsException,
      );
    });
  });
}
