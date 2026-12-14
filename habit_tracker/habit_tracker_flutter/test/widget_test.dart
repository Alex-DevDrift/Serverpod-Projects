import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker/screens/habit_home_screen.dart';
import 'package:habit_tracker/services/habit_repository.dart';
import 'package:habit_tracker/theme/app_theme.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

class FakeHabitRepository implements HabitRepository {
  final List<HabitStreakSummary> _items = [];
  int _nextId = 1;

  @override
  Future<UserProfile> getProfile() async => UserProfile(
        userId: 'user-104',
        displayName: 'Student Member 104',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<UserProfile> updateProfile(String displayName) async => getProfile();

  @override
  Future<void> signOut() async {}

  @override
  Future<List<HabitStreakSummary>> listToday() async => _items;

  @override
  Future<Habit> createHabit(String name, String target, {String? reminderTime}) async {
    final now = DateTime.now().toUtc();
    final h = Habit(
      id: _nextId++,
      ownerId: 'user-104',
      name: name,
      target: target,
      reminderTime: reminderTime,
      createdAt: now,
      updatedAt: now,
    );
    _items.add(
      HabitStreakSummary(
        habit: h,
        doneToday: false,
        currentStreak: 0,
        bestStreak: 0,
        recentDays: [],
      ),
    );
    return h;
  }

  @override
  Future<bool> deleteHabit(int habitId) async {
    _items.removeWhere((i) => i.habit.id == habitId);
    return true;
  }

  @override
  Future<CheckIn> checkIn(int habitId, String dateYmd, bool done) async {
    final idx = _items.indexWhere((i) => i.habit.id == habitId);
    final old = _items[idx];
    final ci = CheckIn(
      habitId: habitId,
      ownerId: 'user-104',
      date: dateYmd,
      done: done,
      updatedAt: DateTime.now().toUtc(),
    );
    _items[idx] = HabitStreakSummary(
      habit: old.habit,
      doneToday: done,
      currentStreak: done ? 1 : 0,
      bestStreak: done ? 1 : 0,
      recentDays: [ci],
    );
    return ci;
  }

  @override
  Future<List<DueReminder>> listDueReminders() async => [];

  @override
  Future<bool> dismissReminder(int reminderId) async => true;
}

void main() {
  testWidgets('Create habit, check in today, and view weekly grid', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: HabitHomeScreen(repository: FakeHabitRepository()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No habits yet. Tap New Habit to start tracking.'), findsOneWidget);

    await tester.tap(find.text('New Habit'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Habit Name'), 'Read');
    await tester.enterText(find.widgetWithText(TextField, 'Daily Target'), '20 pages');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Create Habit'));
    await tester.pumpAndSettle();

    expect(find.text('Read'), findsOneWidget);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    expect(find.textContaining('Current: 1d'), findsOneWidget);
  });
}
