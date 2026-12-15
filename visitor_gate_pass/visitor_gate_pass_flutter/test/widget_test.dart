import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visitor_gate_pass/screens/gate_pass_home_screen.dart';
import 'package:visitor_gate_pass/services/pass_repository.dart';
import 'package:visitor_gate_pass/theme/app_theme.dart';
import 'package:visitor_gate_pass_client/visitor_gate_pass_client.dart';

class _FakePassRepository implements PassRepository {
  final List<VisitorPass> _passes = [];
  final List<VisitLog> _inside = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<VisitorPass> createPass({
    required String visitorLabel,
    required String purpose,
    int validHours = 8,
  }) async {
    final p = VisitorPass(
      id: _passes.length + 1,
      hostId: _userId,
      visitorLabel: visitorLabel,
      purpose: purpose,
      passCode: 'GP-100001',
      status: 'active',
      expiresAt: DateTime.utc(2026, 1, 2),
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _passes.add(p);
    return p;
  }

  @override
  Future<List<VisitorPass>> listMyPasses() async => List.of(_passes);

  @override
  Future<VisitLog> checkIn(String passCode) async {
    final log = VisitLog(
      id: _inside.length + 1,
      passId: 1,
      visitorLabel: 'Visitor 205',
      passCode: passCode,
      checkedInById: _userId,
      checkedInAt: DateTime.utc(2026, 1, 1),
    );
    _inside.add(log);
    return log;
  }

  @override
  Future<VisitLog> checkOut(int visitLogId) async {
    _inside.removeWhere((l) => l.id == visitLogId);
    return VisitLog(
      id: visitLogId,
      passId: 1,
      visitorLabel: 'Visitor 205',
      passCode: 'GP-100001',
      checkedInById: _userId,
      checkedInAt: DateTime.utc(2026, 1, 1),
      checkedOutAt: DateTime.utc(2026, 1, 1),
    );
  }

  @override
  Future<List<VisitLog>> insideNow() async => List.of(_inside);
}

void main() {
  testWidgets('Issue pass and check visitor in/out', (tester) async {
    final repo = _FakePassRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: GatePassHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Visitor label'),
      'Visitor 205',
    );
    await tester.tap(find.text('Create Pass'));
    await tester.pumpAndSettle();
    expect(find.text('Visitor 205 • GP-100001'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Gate check-in code'),
      'GP-100001',
    );
    await tester.tap(find.text('Check In'));
    await tester.pumpAndSettle();
    expect(find.text('Inside Now (1)'), findsOneWidget);
  });
}
