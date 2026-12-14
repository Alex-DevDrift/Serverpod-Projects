import 'package:attendance_checkin/screens/attendance_home_screen.dart';
import 'package:attendance_checkin/services/attendance_repository.dart';
import 'package:attendance_checkin/theme/app_theme.dart';
import 'package:attendance_checkin_client/attendance_checkin_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeAttendanceRepository implements AttendanceRepository {
  @override
  Future<void> signOut() async {}
  @override
  Future<AttendanceSession> createSession(String title, {int durationMinutes = 60}) async =>
      throw UnimplementedError();
  @override
  Future<AttendanceSession> closeSession(int sessionId) async =>
      throw UnimplementedError();
  @override
  Future<List<AttendanceSession>> mySessions() async => [];
  @override
  Future<CheckIn> checkIn(String code, String participantId, String participantName) async =>
      CheckIn(
        sessionId: 1,
        participantId: participantId,
        participantName: participantName,
        checkedInAt: DateTime.now().toUtc(),
      );
  @override
  Stream<PresentListUpdate> presentList(int sessionId) => const Stream.empty();
  @override
  Future<String> exportCsv(int sessionId) async => '';
}

void main() {
  testWidgets('Participant checks in with session code', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: Scaffold(
          body: ParticipantCheckInTab(repository: FakeAttendanceRepository()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Session Code'), 'ABC123');
    await tester.enterText(find.widgetWithText(TextField, 'Participant ID'), 'S104');
    await tester.enterText(find.widgetWithText(TextField, 'Full Name'), 'Student Member 104');
    await tester.tap(find.text('Check In'));
    await tester.pumpAndSettle();

    expect(find.text('Checked in successfully.'), findsOneWidget);
  });
}
