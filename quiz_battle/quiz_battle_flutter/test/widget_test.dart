import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_battle/screens/quiz_home_screen.dart';
import 'package:quiz_battle/services/game_repository.dart';
import 'package:quiz_battle/theme/app_theme.dart';
import 'package:quiz_battle_client/quiz_battle_client.dart';

class _FakeGameRepository implements GameRepository {
  Room? _room;
  final List<Score> _scores = [];

  @override
  Future<RoomCreateResult> createRoom(String title) async {
    _room = Room(
      id: 1,
      code: 'QUIZ99',
      title: title,
      hostToken: 'host-secret',
      status: 'lobby',
      currentQuestionIndex: -1,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    return RoomCreateResult(room: _room!, hostToken: 'host-secret');
  }

  @override
  Future<PlayerJoinResult> joinRoom({
    required String roomCode,
    required String nickname,
  }) async {
    final p = Player(
      id: 1,
      roomId: 1,
      nickname: nickname,
      playerToken: 'p-token',
      joinedAt: DateTime.utc(2026, 1, 1),
    );
    _scores.add(
      Score(
        id: 1,
        roomId: 1,
        playerId: 1,
        nickname: nickname,
        totalPoints: 150,
        updatedAt: DateTime.utc(2026, 1, 1),
      ),
    );
    return PlayerJoinResult(room: _room!, player: p, playerToken: 'p-token');
  }

  @override
  Future<Question> addQuestion({
    required String roomCode,
    required String hostToken,
    required String prompt,
    required List<String> options,
    required int correctIndex,
    int timeLimitSeconds = 20,
  }) async =>
      Question(
        id: 1,
        roomId: 1,
        orderIndex: 0,
        prompt: prompt,
        optionsJson: '[]',
        correctIndex: correctIndex,
        timeLimitSeconds: timeLimitSeconds,
      );

  @override
  Future<Room> startNextQuestion({
    required String roomCode,
    required String hostToken,
  }) async =>
      _room!;

  @override
  Future<Answer> submitAnswer({
    required String roomCode,
    required String playerToken,
    required int questionId,
    required int selectedIndex,
  }) async =>
      Answer(
        id: 1,
        roomId: 1,
        questionId: questionId,
        playerId: 1,
        selectedIndex: selectedIndex,
        pointsAwarded: 150,
        answeredAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<Room> endGame({
    required String roomCode,
    required String hostToken,
  }) async {
    _room = _room!.copyWith(status: 'ended');
    return _room!;
  }

  @override
  Future<List<Score>> leaderboard(String roomCode) async => List.of(_scores);
}

void main() {
  testWidgets('Host creates room and ends quiz', (tester) async {
    final repo = _FakeGameRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: QuizHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Quiz title'),
      'CS101 Quiz',
    );
    await tester.tap(find.text('Create Room'));
    await tester.pumpAndSettle();

    expect(find.text('CS101 Quiz (QUIZ99)'), findsOneWidget);
    await tester.tap(find.text('End Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Status: ENDED'), findsOneWidget);
  });
}
