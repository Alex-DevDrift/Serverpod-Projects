import 'package:quiz_battle_client/quiz_battle_client.dart';

abstract class GameRepository {
  Future<RoomCreateResult> createRoom(String title);
  Future<PlayerJoinResult> joinRoom({
    required String roomCode,
    required String nickname,
  });
  Future<Question> addQuestion({
    required String roomCode,
    required String hostToken,
    required String prompt,
    required List<String> options,
    required int correctIndex,
    int timeLimitSeconds = 20,
  });
  Future<Room> startNextQuestion({
    required String roomCode,
    required String hostToken,
  });
  Future<Answer> submitAnswer({
    required String roomCode,
    required String playerToken,
    required int questionId,
    required int selectedIndex,
  });
  Future<Room> endGame({required String roomCode, required String hostToken});
  Future<List<Score>> leaderboard(String roomCode);
}

class ServerpodGameRepository implements GameRepository {
  ServerpodGameRepository(this.client);

  final Client client;

  @override
  Future<RoomCreateResult> createRoom(String title) =>
      client.game.createRoom(title: title);

  @override
  Future<PlayerJoinResult> joinRoom({
    required String roomCode,
    required String nickname,
  }) =>
      client.game.joinRoom(roomCode: roomCode, nickname: nickname);

  @override
  Future<Question> addQuestion({
    required String roomCode,
    required String hostToken,
    required String prompt,
    required List<String> options,
    required int correctIndex,
    int timeLimitSeconds = 20,
  }) =>
      client.game.addQuestion(
        roomCode: roomCode,
        hostToken: hostToken,
        prompt: prompt,
        options: options,
        correctIndex: correctIndex,
        timeLimitSeconds: timeLimitSeconds,
      );

  @override
  Future<Room> startNextQuestion({
    required String roomCode,
    required String hostToken,
  }) =>
      client.game.startNextQuestion(roomCode: roomCode, hostToken: hostToken);

  @override
  Future<Answer> submitAnswer({
    required String roomCode,
    required String playerToken,
    required int questionId,
    required int selectedIndex,
  }) =>
      client.game.submitAnswer(
        roomCode: roomCode,
        playerToken: playerToken,
        questionId: questionId,
        selectedIndex: selectedIndex,
      );

  @override
  Future<Room> endGame({
    required String roomCode,
    required String hostToken,
  }) =>
      client.game.endGame(roomCode: roomCode, hostToken: hostToken);

  @override
  Future<List<Score>> leaderboard(String roomCode) =>
      client.game.leaderboard(roomCode);
}
