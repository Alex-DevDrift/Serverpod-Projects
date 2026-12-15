import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class GameEndpoint extends Endpoint {
  static String _channelName(String code) => 'quiz_room_$code';

  static String _randomToken([int len = 24]) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final rng = Random.secure();
    return List.generate(len, (_) => chars[rng.nextInt(chars.length)]).join();
  }

  static String _randomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rng = Random.secure();
    return List.generate(6, (_) => chars[rng.nextInt(chars.length)]).join();
  }

  Future<RoomCreateResult> createRoom(
    Session session, {
    required String title,
  }) async {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 100) {
      throw ArgumentError('Room title must be 1 to 100 characters.');
    }
    final hostToken = _randomToken();
    final room = await Room.db.insertRow(
      session,
      Room(
        code: _randomCode(),
        title: cleanTitle,
        hostToken: hostToken,
        status: 'lobby',
        currentQuestionIndex: -1,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return RoomCreateResult(room: room, hostToken: hostToken);
  }

  Future<Question> addQuestion(
    Session session, {
    required String roomCode,
    required String hostToken,
    required String prompt,
    required List<String> options,
    required int correctIndex,
    int timeLimitSeconds = 20,
  }) async {
    final room = await _requireHost(session, roomCode, hostToken);
    if (room.status == 'ended') {
      throw Exception('Cannot add questions to an ended room.');
    }
    if (options.length < 2 || options.length > 6) {
      throw ArgumentError('Provide 2 to 6 options.');
    }
    if (correctIndex < 0 || correctIndex >= options.length) {
      throw ArgumentError('Invalid correctIndex.');
    }
    final count = await Question.db.count(
      session,
      where: (t) => t.roomId.equals(room.id!),
    );
    return Question.db.insertRow(
      session,
      Question(
        roomId: room.id!,
        orderIndex: count,
        prompt: prompt.trim(),
        optionsJson: jsonEncode(options.map((o) => o.trim()).toList()),
        correctIndex: correctIndex,
        timeLimitSeconds: timeLimitSeconds.clamp(5, 120),
      ),
    );
  }

  Future<PlayerJoinResult> joinRoom(
    Session session, {
    required String roomCode,
    required String nickname,
  }) async {
    final code = roomCode.trim().toUpperCase();
    final room = await Room.db.findFirstRow(
      session,
      where: (t) => t.code.equals(code),
    );
    if (room == null) throw Exception('Room not found.');
    if (room.status == 'ended') throw Exception('Quiz has already ended.');

    final cleanName = nickname.trim();
    if (cleanName.isEmpty || cleanName.length > 40) {
      throw ArgumentError('Nickname must be 1 to 40 characters.');
    }

    final token = _randomToken();
    final now = DateTime.now().toUtc();
    final player = await session.db.transaction((transaction) async {
      final p = await Player.db.insertRow(
        session,
        Player(
          roomId: room.id!,
          nickname: cleanName,
          playerToken: token,
          joinedAt: now,
        ),
        transaction: transaction,
      );
      await Score.db.insertRow(
        session,
        Score(
          roomId: room.id!,
          playerId: p.id!,
          nickname: cleanName,
          totalPoints: 0,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      return p;
    });

    await _broadcastLeaderboard(session, room);
    return PlayerJoinResult(room: room, player: player, playerToken: token);
  }

  Future<Room> startNextQuestion(
    Session session, {
    required String roomCode,
    required String hostToken,
  }) async {
    final room = await _requireHost(session, roomCode, hostToken);
    if (room.status == 'ended') throw Exception('Room has already ended.');

    final nextIndex = room.currentQuestionIndex + 1;
    final question = await Question.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(room.id!) & t.orderIndex.equals(nextIndex),
    );
    if (question == null) {
      return endGame(session, roomCode: roomCode, hostToken: hostToken);
    }

    final deadline = DateTime.now().toUtc().add(
          Duration(seconds: question.timeLimitSeconds),
        );
    return Room.db.updateRow(
      session,
      room.copyWith(
        status: 'active',
        currentQuestionIndex: nextIndex,
        questionDeadlineAt: deadline,
      ),
    );
  }

  Future<Answer> submitAnswer(
    Session session, {
    required String roomCode,
    required String playerToken,
    required int questionId,
    required int selectedIndex,
  }) async {
    final code = roomCode.trim().toUpperCase();
    final room = await Room.db.findFirstRow(
      session,
      where: (t) => t.code.equals(code),
    );
    if (room == null) throw Exception('Room not found.');
    if (room.status == 'ended') {
      throw Exception('Quiz has ended; results are frozen.');
    }

    final player = await Player.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(room.id!) & t.playerToken.equals(playerToken),
    );
    if (player == null) throw Exception('Player not registered in room.');

    final question = await Question.db.findById(session, questionId);
    if (question == null || question.roomId != room.id) {
      throw Exception('Question not found in room.');
    }

    final now = DateTime.now().toUtc();
    final deadline = room.questionDeadlineAt;
    final isLate = deadline == null || now.isAfter(deadline);
    final isCorrect = selectedIndex == question.correctIndex;

    // Late answers score zero!
    final int points;
    if (isLate || !isCorrect) {
      points = 0;
    } else {
      final remaining = deadline.difference(now).inSeconds.clamp(0, 120);
      points = 100 + (remaining * 5);
    }

    final saved = await session.db.transaction((transaction) async {
      final existing = await Answer.db.findFirstRow(
        session,
        where: (t) =>
            t.questionId.equals(questionId) & t.playerId.equals(player.id!),
        transaction: transaction,
      );
      if (existing != null) {
        throw Exception('Already answered this question.');
      }

      final ans = await Answer.db.insertRow(
        session,
        Answer(
          roomId: room.id!,
          questionId: questionId,
          playerId: player.id!,
          selectedIndex: selectedIndex,
          pointsAwarded: points,
          answeredAt: now,
        ),
        transaction: transaction,
      );

      final score = await Score.db.findFirstRow(
        session,
        where: (t) =>
            t.roomId.equals(room.id!) & t.playerId.equals(player.id!),
        transaction: transaction,
      );
      if (score != null && points > 0) {
        await Score.db.updateRow(
          session,
          score.copyWith(
            totalPoints: score.totalPoints + points,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }
      return ans;
    });

    await _broadcastLeaderboard(session, room);
    return saved;
  }

  Future<Room> endGame(
    Session session, {
    required String roomCode,
    required String hostToken,
  }) async {
    final room = await _requireHost(session, roomCode, hostToken);
    final updated = await Room.db.updateRow(
      session,
      room.copyWith(status: 'ended'),
    );
    await _broadcastLeaderboard(session, updated);
    return updated;
  }

  Future<List<Score>> leaderboard(Session session, String roomCode) async {
    final code = roomCode.trim().toUpperCase();
    final room = await Room.db.findFirstRow(
      session,
      where: (t) => t.code.equals(code),
    );
    if (room == null) throw Exception('Room not found.');
    return Score.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderByList: (t) => [t.totalPoints.desc(), t.updatedAt.asc()],
    );
  }

  Stream<Score> watchLeaderboard(Session session, String roomCode) async* {
    final code = roomCode.trim().toUpperCase();
    final initial = await leaderboard(session, code);
    for (final s in initial) {
      yield s;
    }
    final stream = session.messages.createStream<Score>(_channelName(code));
    await for (final item in stream) {
      yield item;
    }
  }

  Future<void> _broadcastLeaderboard(Session session, Room room) async {
    final scores = await Score.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderByList: (t) => [t.totalPoints.desc()],
    );
    for (final s in scores) {
      await session.messages.postMessage(_channelName(room.code), s);
    }
  }

  Future<Room> _requireHost(
    Session session,
    String roomCode,
    String hostToken,
  ) async {
    final code = roomCode.trim().toUpperCase();
    final room = await Room.db.findFirstRow(
      session,
      where: (t) => t.code.equals(code),
    );
    if (room == null || room.hostToken != hostToken) {
      throw Exception('Host permission required.');
    }
    return room;
  }
}
