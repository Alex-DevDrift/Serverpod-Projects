import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../helpers/streak_calculator.dart';

/// Habit CRUD, daily check-ins, streak math, and server-scheduled reminders.
class HabitEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _requireUserId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw Exception('Authentication required.');
    }
    return userId;
  }

  String? _validateReminderTime(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final trimmed = raw.trim();
    final match = RegExp(r'^([01]\d|2[0-3]):([0-5]\d)$').firstMatch(trimmed);
    if (match == null) {
      throw Exception('Reminder time must be in HH:mm 24-hour format.');
    }
    return trimmed;
  }

  DateTime _nextReminderUtc(String hhmm) {
    final parts = hhmm.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    final now = DateTime.now().toUtc();
    var target = DateTime.utc(now.year, now.month, now.day, hour, minute);
    if (!target.isAfter(now)) {
      target = target.add(const Duration(days: 1));
    }
    return target;
  }

  Future<Habit> create(
    Session session,
    String name,
    String target, {
    String? reminderTime,
  }) async {
    final userId = _requireUserId(session);
    final cleanName = name.trim();
    final cleanTarget = target.trim();
    if (cleanName.isEmpty || cleanName.length > 100) {
      throw Exception('Habit name must be between 1 and 100 characters.');
    }
    if (cleanTarget.isEmpty || cleanTarget.length > 80) {
      throw Exception('Daily target must be between 1 and 80 characters.');
    }
    final validTime = _validateReminderTime(reminderTime);

    final now = DateTime.now().toUtc();
    final habit = await Habit.db.insertRow(
      session,
      Habit(
        ownerId: userId,
        name: cleanName,
        target: cleanTarget,
        reminderTime: validTime,
        createdAt: now,
        updatedAt: now,
      ),
    );

    if (validTime != null) {
      await session.serverpod.futureCalls
          .callAtTime(
            _nextReminderUtc(validTime),
            identifier: 'habit_reminder_${habit.id}',
          )
          .habitReminderCall
          .invoke(ReminderPayload(habitId: habit.id!, ownerId: userId));
    }

    return habit;
  }

  Future<Habit> update(
    Session session,
    int habitId,
    String name,
    String target, {
    String? reminderTime,
  }) async {
    final userId = _requireUserId(session);
    final existing = await Habit.db.findById(session, habitId);
    if (existing == null || existing.ownerId != userId) {
      throw Exception('Habit not found.');
    }
    final cleanName = name.trim();
    final cleanTarget = target.trim();
    if (cleanName.isEmpty || cleanName.length > 100) {
      throw Exception('Habit name must be between 1 and 100 characters.');
    }
    if (cleanTarget.isEmpty || cleanTarget.length > 80) {
      throw Exception('Daily target must be between 1 and 80 characters.');
    }
    final validTime = _validateReminderTime(reminderTime);

    existing.name = cleanName;
    existing.target = cleanTarget;
    existing.reminderTime = validTime;
    existing.updatedAt = DateTime.now().toUtc();
    return Habit.db.updateRow(session, existing);
  }

  Future<bool> delete(Session session, int habitId) async {
    final userId = _requireUserId(session);
    final existing = await Habit.db.findById(session, habitId);
    if (existing == null || existing.ownerId != userId) {
      throw Exception('Habit not found.');
    }
    await CheckIn.db.deleteWhere(
      session,
      where: (t) => t.habitId.equals(habitId),
    );
    await DueReminder.db.deleteWhere(
      session,
      where: (t) => t.habitId.equals(habitId),
    );
    await Habit.db.deleteRow(session, existing);
    return true;
  }

  Future<CheckIn> checkIn(
    Session session,
    int habitId,
    String dateYmd,
    bool done,
  ) async {
    final userId = _requireUserId(session);
    final habit = await Habit.db.findById(session, habitId);
    if (habit == null || habit.ownerId != userId) {
      throw Exception('Habit not found.');
    }
    StreakCalculator.parseYmd(dateYmd);

    final existing = await CheckIn.db.findFirstRow(
      session,
      where: (t) => t.habitId.equals(habitId) & t.date.equals(dateYmd),
    );
    final now = DateTime.now().toUtc();
    if (existing != null) {
      existing.done = done;
      existing.updatedAt = now;
      return CheckIn.db.updateRow(session, existing);
    }
    return CheckIn.db.insertRow(
      session,
      CheckIn(
        habitId: habitId,
        ownerId: userId,
        date: dateYmd,
        done: done,
        updatedAt: now,
      ),
    );
  }

  Future<List<HabitStreakSummary>> listToday(
    Session session, {
    String? todayYmd,
  }) async {
    final userId = _requireUserId(session);
    final effectiveToday =
        todayYmd ?? StreakCalculator.formatYmd(DateTime.now().toUtc());
    final habits = await Habit.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderBy: (t) => t.createdAt,
    );

    final summaries = <HabitStreakSummary>[];
    for (final h in habits) {
      summaries.add(await _buildSummary(session, h, effectiveToday));
    }
    return summaries;
  }

  Future<HabitStreakSummary> streaks(
    Session session,
    int habitId, {
    String? todayYmd,
  }) async {
    final userId = _requireUserId(session);
    final habit = await Habit.db.findById(session, habitId);
    if (habit == null || habit.ownerId != userId) {
      throw Exception('Habit not found.');
    }
    final effectiveToday =
        todayYmd ?? StreakCalculator.formatYmd(DateTime.now().toUtc());
    return _buildSummary(session, habit, effectiveToday);
  }

  Future<HabitStreakSummary> _buildSummary(
    Session session,
    Habit habit,
    String todayYmd,
  ) async {
    final checkIns = await CheckIn.db.find(
      session,
      where: (t) => t.habitId.equals(habit.id!),
      orderBy: (t) => t.date,
    );
    final doneDates = checkIns.where((c) => c.done).map((c) => c.date);
    final streak = StreakCalculator.compute(doneDates, todayYmd);
    final doneToday = checkIns.any((c) => c.date == todayYmd && c.done);

    return HabitStreakSummary(
      habit: habit,
      doneToday: doneToday,
      currentStreak: streak.currentStreak,
      bestStreak: streak.bestStreak,
      recentDays: checkIns,
    );
  }

  Future<List<DueReminder>> listDueReminders(Session session) async {
    final userId = _requireUserId(session);
    return DueReminder.db.find(
      session,
      where: (t) => t.ownerId.equals(userId) & t.dismissed.equals(false),
      orderByList: (t) => [t.dueAt.desc()],
    );
  }

  Future<bool> dismissReminder(Session session, int reminderId) async {
    final userId = _requireUserId(session);
    final reminder = await DueReminder.db.findById(session, reminderId);
    if (reminder == null || reminder.ownerId != userId) {
      throw Exception('Reminder not found.');
    }
    reminder.dismissed = true;
    await DueReminder.db.updateRow(session, reminder);
    return true;
  }
}
