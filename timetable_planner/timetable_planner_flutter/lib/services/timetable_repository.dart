import 'package:timetable_planner_client/timetable_planner_client.dart';

abstract class TimetableRepository {
  Future<Timetable> getOrCreateDefaultTimetable();
  Future<List<TimetableEntry>> listWeek(int timetableId);
  Future<List<TimetableEntry>> listToday(int timetableId, {int? dayOfWeek});
  Future<TimetableEntryResult> addEntry({
    required int timetableId,
    required String subject,
    required String location,
    required int dayOfWeek,
    required int startMinutes,
    required int endMinutes,
    int reminderMinutesBefore = 15,
    bool allowOverlap = false,
  });
  Future<bool> deleteEntry(int entryId);
  Future<List<TimetableEntry>> listDueReminders(int timetableId);
}

class ServerpodTimetableRepository implements TimetableRepository {
  ServerpodTimetableRepository(this.client);

  final Client client;

  @override
  Future<Timetable> getOrCreateDefaultTimetable() =>
      client.timetable.getOrCreateDefaultTimetable();

  @override
  Future<List<TimetableEntry>> listWeek(int timetableId) =>
      client.timetable.listWeek(timetableId);

  @override
  Future<List<TimetableEntry>> listToday(int timetableId, {int? dayOfWeek}) =>
      client.timetable.listToday(timetableId, dayOfWeek: dayOfWeek);

  @override
  Future<TimetableEntryResult> addEntry({
    required int timetableId,
    required String subject,
    required String location,
    required int dayOfWeek,
    required int startMinutes,
    required int endMinutes,
    int reminderMinutesBefore = 15,
    bool allowOverlap = false,
  }) =>
      client.timetable.addEntry(
        timetableId: timetableId,
        subject: subject,
        location: location,
        dayOfWeek: dayOfWeek,
        startMinutes: startMinutes,
        endMinutes: endMinutes,
        reminderMinutesBefore: reminderMinutesBefore,
        allowOverlap: allowOverlap,
      );

  @override
  Future<bool> deleteEntry(int entryId) =>
      client.timetable.deleteEntry(entryId);

  @override
  Future<List<TimetableEntry>> listDueReminders(int timetableId) =>
      client.timetable.listDueReminders(timetableId);
}
