import 'package:habit_tracker_client/habit_tracker_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class HabitRepository {
  Future<UserProfile> getProfile();
  Future<UserProfile> updateProfile(String displayName);
  Future<void> signOut();

  Future<List<HabitStreakSummary>> listToday();
  Future<Habit> createHabit(String name, String target, {String? reminderTime});
  Future<bool> deleteHabit(int habitId);
  Future<CheckIn> checkIn(int habitId, String dateYmd, bool done);
  Future<List<DueReminder>> listDueReminders();
  Future<bool> dismissReminder(int reminderId);
}

class ServerpodHabitRepository implements HabitRepository {
  final Client client;
  ServerpodHabitRepository(this.client);

  @override
  Future<UserProfile> getProfile() => client.profile.getProfile();
  @override
  Future<UserProfile> updateProfile(String displayName) =>
      client.profile.updateProfile(displayName);
  @override
  Future<void> signOut() => client.auth.signOutDevice();

  @override
  Future<List<HabitStreakSummary>> listToday() => client.habit.listToday();
  @override
  Future<Habit> createHabit(String name, String target, {String? reminderTime}) =>
      client.habit.create(name, target, reminderTime: reminderTime);
  @override
  Future<bool> deleteHabit(int habitId) => client.habit.delete(habitId);
  @override
  Future<CheckIn> checkIn(int habitId, String dateYmd, bool done) =>
      client.habit.checkIn(habitId, dateYmd, done);
  @override
  Future<List<DueReminder>> listDueReminders() => client.habit.listDueReminders();
  @override
  Future<bool> dismissReminder(int reminderId) =>
      client.habit.dismissReminder(reminderId);
}
