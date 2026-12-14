import 'package:habit_tracker_server/src/future_calls/habit_reminder_call.dart';
import 'package:habit_tracker_server/src/generated/protocol.dart';
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Habit and Profile endpoints', (sessionBuilder, endpoints) {
    final userA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '11111111-1111-1111-1111-111111111111',
        {},
      ),
    );
    final userB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '22222222-2222-2222-2222-222222222222',
        {},
      ),
    );

    test('unauthenticated access is rejected', () async {
      await expectLater(
        endpoints.habit.listToday(sessionBuilder),
        throwsException,
      );
    });

    test('streaks compute accurately across month boundaries and missed days', () async {
      final habit = await endpoints.habit.create(
        userA,
        'Read',
        '20 pages',
        reminderTime: '08:30',
      );

      // Month boundary run: Jan 30, Jan 31, Feb 1, Feb 2 -> 4-day streak.
      await endpoints.habit.checkIn(userA, habit.id!, '2026-01-30', true);
      await endpoints.habit.checkIn(userA, habit.id!, '2026-01-31', true);
      await endpoints.habit.checkIn(userA, habit.id!, '2026-02-01', true);
      await endpoints.habit.checkIn(userA, habit.id!, '2026-02-02', true);

      final atFeb2 = await endpoints.habit.streaks(
        userA,
        habit.id!,
        todayYmd: '2026-02-02',
      );
      expect(atFeb2.doneToday, isTrue);
      expect(atFeb2.currentStreak, 4);
      expect(atFeb2.bestStreak, 4);

      // Miss Feb 3, check in Feb 4 -> currentStreak resets to 1, bestStreak remains 4.
      await endpoints.habit.checkIn(userA, habit.id!, '2026-02-04', true);
      final atFeb4 = await endpoints.habit.streaks(
        userA,
        habit.id!,
        todayYmd: '2026-02-04',
      );
      expect(atFeb4.currentStreak, 1);
      expect(atFeb4.bestStreak, 4);
    });

    test('users only see and modify their own habits and check-ins', () async {
      final habitA = await endpoints.habit.create(userA, 'Stretch', '10 mins');

      final userBList = await endpoints.habit.listToday(userB);
      expect(userBList, isEmpty);

      await expectLater(
        endpoints.habit.streaks(userB, habitA.id!),
        throwsException,
      );
      await expectLater(
        endpoints.habit.checkIn(userB, habitA.id!, '2026-02-04', true),
        throwsException,
      );
      await expectLater(
        endpoints.habit.update(userB, habitA.id!, 'Hacked', '0 mins'),
        throwsException,
      );
      await expectLater(
        endpoints.habit.delete(userB, habitA.id!),
        throwsException,
      );
    });

    test('reminder future call records due reminder for owner and can be dismissed', () async {
      final habit = await endpoints.habit.create(
        userA,
        'Hydrate',
        '8 glasses',
        reminderTime: '09:00',
      );

      final session = userA.build();
      try {
        await HabitReminderCall().invoke(
          session,
          ReminderPayload(
            habitId: habit.id!,
            ownerId: '11111111-1111-1111-1111-111111111111',
          ),
        );
      } finally {
        await session.close();
      }

      final remindersA = await endpoints.habit.listDueReminders(userA);
      expect(remindersA.length, 1);
      expect(remindersA.first.habitId, habit.id);

      final remindersB = await endpoints.habit.listDueReminders(userB);
      expect(remindersB, isEmpty);

      await endpoints.habit.dismissReminder(userA, remindersA.first.id!);
      final afterDismiss = await endpoints.habit.listDueReminders(userA);
      expect(afterDismiss, isEmpty);
    });
  });
}
