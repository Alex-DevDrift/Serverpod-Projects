import 'package:clinic_token_queue/screens/queue_home_screen.dart';
import 'package:clinic_token_queue/services/queue_repository.dart';
import 'package:clinic_token_queue/theme/app_theme.dart';
import 'package:clinic_token_queue_client/clinic_token_queue_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeQueueRepository implements QueueRepository {
  Counter? _counter;
  final List<Token> _tokens = [];

  @override
  Future<CounterCreateResult> createCounter({
    required String name,
    required String code,
    int avgConsultMinutes = 5,
  }) async {
    _counter = Counter(
      id: 1,
      name: name,
      code: code,
      doctorToken: 'doc-secret',
      currentTokenNumber: 0,
      avgConsultMinutes: avgConsultMinutes,
      isOpen: true,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    return CounterCreateResult(counter: _counter!, doctorToken: 'doc-secret');
  }

  @override
  Future<Token> issueToken({
    required int counterId,
    required String patientLabel,
  }) async {
    final t = Token(
      id: _tokens.length + 1,
      counterId: counterId,
      tokenNumber: _tokens.length + 1,
      patientLabel: patientLabel,
      status: 'waiting',
      issuedAt: DateTime.utc(2026, 1, 1),
    );
    _tokens.add(t);
    return t;
  }

  @override
  Future<Token?> callNext({
    required int counterId,
    required String doctorToken,
  }) async {
    final idx = _tokens.indexWhere((t) => t.status == 'waiting');
    if (idx == -1) return null;
    _tokens[idx] = _tokens[idx].copyWith(status: 'called');
    return _tokens[idx];
  }

  @override
  Future<QueueBoardState> getBoard(int counterId) async {
    final waiting = _tokens.where((t) => t.status == 'waiting').toList();
    final called = _tokens.where((t) => t.status == 'called').firstOrNull;
    final done = _tokens.where((t) => t.status == 'done').length;
    return QueueBoardState(
      counter: _counter!,
      calledToken: called,
      waitingTokens: waiting,
      estimatedWaitMinutes: waiting.length * 5,
      completedTodayCount: done,
    );
  }
}

void main() {
  testWidgets('Open counter, issue token, and call next', (tester) async {
    final repo = _FakeQueueRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: QueueHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Open Counter'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Visitor label'),
      'Visitor 101',
    );
    await tester.tap(find.text('Take Token'));
    await tester.pumpAndSettle();
    expect(find.text('Visitor 101'), findsOneWidget);

    await tester.tap(find.text('Call Next'));
    await tester.pumpAndSettle();
    expect(find.text('Now Serving: #1 (Visitor 101)'), findsOneWidget);
  });
}
