import 'package:test/test.dart';

import '../../lib/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given GameEndpoint', (sessionBuilder, endpoints) {
    test('late answers score zero and host end freezes results', () async {
      final created = await endpoints.game.createRoom(
        sessionBuilder,
        title: 'CS101 Quiz',
      );
      final code = created.room.code;
      final hostToken = created.hostToken;

      final q1 = await endpoints.game.addQuestion(
        sessionBuilder,
        roomCode: code,
        hostToken: hostToken,
        prompt: 'What is 2 + 2?',
        options: ['3', '4', '5'],
        correctIndex: 1,
        timeLimitSeconds: 20,
      );

      final p1 = await endpoints.game.joinRoom(
        sessionBuilder,
        roomCode: code,
        nickname: 'Player One',
      );
      final p2 = await endpoints.game.joinRoom(
        sessionBuilder,
        roomCode: code,
        nickname: 'Player Two',
      );

      await endpoints.game.startNextQuestion(
        sessionBuilder,
        roomCode: code,
        hostToken: hostToken,
      );

      final a1 = await endpoints.game.submitAnswer(
        sessionBuilder,
        roomCode: code,
        playerToken: p1.playerToken,
        questionId: q1.id!,
        selectedIndex: 1,
      );
      expect(a1.pointsAwarded, greaterThan(0));

      // Force deadline into the past to verify late answers score zero.
      final internal = sessionBuilder.build();
      final roomRow = await Room.db.findById(internal, created.room.id!);
      await Room.db.updateRow(
        internal,
        roomRow!.copyWith(
          questionDeadlineAt: DateTime.now().toUtc().subtract(
                const Duration(seconds: 5),
              ),
        ),
      );

      final lateAns = await endpoints.game.submitAnswer(
        sessionBuilder,
        roomCode: code,
        playerToken: p2.playerToken,
        questionId: q1.id!,
        selectedIndex: 1,
      );
      expect(lateAns.pointsAwarded, 0);

      // Host ends game -> subsequent submissions rejected.
      await endpoints.game.endGame(
        sessionBuilder,
        roomCode: code,
        hostToken: hostToken,
      );
      await expectLater(
        endpoints.game.submitAnswer(
          sessionBuilder,
          roomCode: code,
          playerToken: p1.playerToken,
          questionId: q1.id!,
          selectedIndex: 1,
        ),
        throwsException,
      );

      final board = await endpoints.game.leaderboard(sessionBuilder, code);
      expect(board.first.nickname, 'Player One');
      expect(board.first.totalPoints, greaterThan(0));
    });
  });
}
