import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';

/// Persisted server-side reminder future call; records an in-app DueReminder
/// and schedules the next day's reminder.
class HabitReminderCall extends FutureCall<ReminderPayload> {
  @override
  Future<void> invoke(Session session, ReminderPayload? object) async {
    if (object == null) return;
    final habit = await Habit.db.findById(session, object.habitId);
    if (habit == null ||
        habit.ownerId != object.ownerId ||
        habit.reminderTime == null) {
      return;
    }

    final now = DateTime.now().toUtc();
    await DueReminder.db.insertRow(
      session,
      DueReminder(
        ownerId: habit.ownerId,
        habitId: habit.id!,
        habitName: habit.name,
        message: 'Reminder for "${habit.name}" (${habit.target})',
        dueAt: now,
        dismissed: false,
      ),
    );

    await session.serverpod.futureCalls
        .callWithDelay(
          const Duration(days: 1),
          identifier: 'habit_reminder_${habit.id}',
        )
        .habitReminderCall
        .invoke(object);
  }
}
