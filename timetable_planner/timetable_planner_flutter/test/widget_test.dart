import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timetable_planner/screens/timetable_home_screen.dart';
import 'package:timetable_planner/services/timetable_repository.dart';
import 'package:timetable_planner/theme/app_theme.dart';
import 'package:timetable_planner_client/timetable_planner_client.dart';

class _FakeTimetableRepository implements TimetableRepository {
  final List<TimetableEntry> _entries = [];
  int _nextId = 1;

  @override
  Future<Timetable> getOrCreateDefaultTimetable() async {
    return Timetable(
      id: 1,
      ownerId: UuidValue.fromString('11111111-1111-4111-8111-111111111111'),
      title: 'Weekly Timetable',
      semesterLabel: 'Current Term',
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );
  }

  @override
  Future<List<TimetableEntry>> listWeek(int timetableId) async =>
      List.of(_entries);

  @override
  Future<List<TimetableEntry>> listToday(int timetableId, {int? dayOfWeek}) async {
    final day = dayOfWeek ?? 1;
    return _entries.where((e) => e.dayOfWeek == day).toList();
  }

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
  }) async {
    final overlaps = _entries
        .where((e) =>
            e.dayOfWeek == dayOfWeek &&
            startMinutes < e.endMinutes &&
            e.startMinutes < endMinutes)
        .map((e) => e.subject)
        .toList();
    if (overlaps.isNotEmpty && !allowOverlap) {
      throw ArgumentError('Time clash detected with: ${overlaps.join(', ')}');
    }
    final entry = TimetableEntry(
      id: _nextId++,
      timetableId: timetableId,
      ownerId: UuidValue.fromString('11111111-1111-4111-8111-111111111111'),
      subject: subject,
      location: location.isEmpty ? 'Room TBD' : location,
      dayOfWeek: dayOfWeek,
      startMinutes: startMinutes,
      endMinutes: endMinutes,
      reminderMinutesBefore: reminderMinutesBefore,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _entries.add(entry);
    return TimetableEntryResult(
      entry: entry,
      hasOverlap: overlaps.isNotEmpty,
      overlappingSubjects: overlaps,
    );
  }

  @override
  Future<bool> deleteEntry(int entryId) async {
    _entries.removeWhere((e) => e.id == entryId);
    return true;
  }

  @override
  Future<List<TimetableEntry>> listDueReminders(int timetableId) async =>
      _entries.where((e) => e.reminderSentAt != null).toList();
}

void main() {
  testWidgets('Add class and view Today schedule', (tester) async {
    final repo = _FakeTimetableRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: TimetableHomeScreen(repository: repo, initialDayOfWeek: 1),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No classes scheduled for Mon'), findsOneWidget);
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add Class'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Subject'),
      'Algorithms',
    );
    await tester.tap(find.text('Save Class'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();
    expect(find.text('Algorithms'), findsOneWidget);
  });
}
