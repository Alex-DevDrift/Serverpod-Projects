import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class TimetableEndpoint extends Endpoint {
  Future<Timetable> getOrCreateDefaultTimetable(Session session) async {
    final userId = requireAuthUserId(session);
    final existing = await Timetable.db.findFirstRow(
      session,
      where: (t) => t.ownerId.equals(userId),
    );
    if (existing != null) return existing;

    final now = DateTime.now().toUtc();
    return Timetable.db.insertRow(
      session,
      Timetable(
        ownerId: userId,
        title: 'Weekly Timetable',
        semesterLabel: 'Current Term',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<TimetableEntryResult> addEntry(
    Session session, {
    required int timetableId,
    required String subject,
    required String location,
    required int dayOfWeek,
    required int startMinutes,
    required int endMinutes,
    int reminderMinutesBefore = 15,
    bool allowOverlap = false,
  }) async {
    final userId = requireAuthUserId(session);
    final timetable = await Timetable.db.findById(session, timetableId);
    if (timetable == null || timetable.ownerId != userId) {
      throw Exception('Timetable not found.');
    }

    final cleanSubject = subject.trim();
    final cleanLocation = location.trim();
    if (cleanSubject.isEmpty || cleanSubject.length > 100) {
      throw ArgumentError('Subject must be 1 to 100 characters.');
    }
    if (dayOfWeek < 1 || dayOfWeek > 7) {
      throw ArgumentError('Day of week must be between 1 (Mon) and 7 (Sun).');
    }
    if (startMinutes < 0 || endMinutes > 1440 || startMinutes >= endMinutes) {
      throw ArgumentError('Invalid start/end time range.');
    }
    if (reminderMinutesBefore < 0 || reminderMinutesBefore > 120) {
      throw ArgumentError('Reminder lead time must be 0 to 120 minutes.');
    }

    final sameDay = await TimetableEntry.db.find(
      session,
      where: (t) =>
          t.timetableId.equals(timetableId) &
          t.ownerId.equals(userId) &
          t.dayOfWeek.equals(dayOfWeek),
    );

    final overlapping = <String>[];
    for (final other in sameDay) {
      if (startMinutes < other.endMinutes && other.startMinutes < endMinutes) {
        overlapping.add(other.subject);
      }
    }

    if (overlapping.isNotEmpty && !allowOverlap) {
      throw ArgumentError(
        'Time clash detected with: ${overlapping.join(', ')}',
      );
    }

    final now = DateTime.now().toUtc();
    final saved = await TimetableEntry.db.insertRow(
      session,
      TimetableEntry(
        timetableId: timetableId,
        ownerId: userId,
        subject: cleanSubject,
        location: cleanLocation.isEmpty ? 'Room TBD' : cleanLocation,
        dayOfWeek: dayOfWeek,
        startMinutes: startMinutes,
        endMinutes: endMinutes,
        reminderMinutesBefore: reminderMinutesBefore,
        createdAt: now,
      ),
    );

    final nextTime = _nextOccurrenceUtc(now, dayOfWeek, startMinutes).subtract(
      Duration(minutes: reminderMinutesBefore),
    );
    await session.serverpod.futureCalls
        .callAtTime(nextTime.isAfter(now) ? nextTime : now)
        .classReminderCall
        .invoke(saved);

    return TimetableEntryResult(
      entry: saved,
      hasOverlap: overlapping.isNotEmpty,
      overlappingSubjects: overlapping,
    );
  }

  Future<List<TimetableEntry>> listWeek(
    Session session,
    int timetableId,
  ) async {
    final userId = requireAuthUserId(session);
    final timetable = await Timetable.db.findById(session, timetableId);
    if (timetable == null || timetable.ownerId != userId) {
      throw Exception('Timetable not found.');
    }
    return TimetableEntry.db.find(
      session,
      where: (t) =>
          t.timetableId.equals(timetableId) & t.ownerId.equals(userId),
      orderByList: (t) => [t.dayOfWeek.asc(), t.startMinutes.asc()],
    );
  }

  Future<List<TimetableEntry>> listToday(
    Session session,
    int timetableId, {
    int? dayOfWeek,
  }) async {
    final userId = requireAuthUserId(session);
    final timetable = await Timetable.db.findById(session, timetableId);
    if (timetable == null || timetable.ownerId != userId) {
      throw Exception('Timetable not found.');
    }
    final targetDay = dayOfWeek ?? DateTime.now().weekday;
    return TimetableEntry.db.find(
      session,
      where: (t) =>
          t.timetableId.equals(timetableId) &
          t.ownerId.equals(userId) &
          t.dayOfWeek.equals(targetDay),
      orderByList: (t) => [t.startMinutes.asc()],
    );
  }

  Future<bool> deleteEntry(Session session, int entryId) async {
    final userId = requireAuthUserId(session);
    final entry = await TimetableEntry.db.findById(session, entryId);
    if (entry == null || entry.ownerId != userId) {
      throw Exception('Entry not found.');
    }
    await TimetableEntry.db.deleteRow(session, entry);
    return true;
  }

  Future<List<TimetableEntry>> listDueReminders(
    Session session,
    int timetableId,
  ) async {
    final userId = requireAuthUserId(session);
    final timetable = await Timetable.db.findById(session, timetableId);
    if (timetable == null || timetable.ownerId != userId) {
      throw Exception('Timetable not found.');
    }
    return TimetableEntry.db.find(
      session,
      where: (t) =>
          t.timetableId.equals(timetableId) &
          t.ownerId.equals(userId) &
          t.reminderSentAt.notEquals(null),
      orderByList: (t) => [t.reminderSentAt.desc()],
    );
  }

  static DateTime _nextOccurrenceUtc(
    DateTime now,
    int dayOfWeek,
    int startMinutes,
  ) {
    final daysAhead = (dayOfWeek - now.weekday + 7) % 7;
    final candidate = DateTime.utc(
      now.year,
      now.month,
      now.day,
      startMinutes ~/ 60,
      startMinutes % 60,
    ).add(Duration(days: daysAhead));
    return candidate.isAfter(now)
        ? candidate
        : candidate.add(const Duration(days: 7));
  }
}
