import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class QueueEndpoint extends Endpoint {
  static String _channel(int counterId) => 'clinic_board_$counterId';

  static String _randomToken([int len = 24]) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final rng = Random.secure();
    return List.generate(len, (_) => chars[rng.nextInt(chars.length)]).join();
  }

  Future<CounterCreateResult> createCounter(
    Session session, {
    required String name,
    required String code,
    int avgConsultMinutes = 5,
  }) async {
    final cleanName = name.trim();
    final cleanCode = code.trim().toUpperCase();
    if (cleanName.isEmpty || cleanCode.isEmpty) {
      throw ArgumentError('Counter name and code are required.');
    }
    final docToken = _randomToken();
    final counter = await Counter.db.insertRow(
      session,
      Counter(
        name: cleanName,
        code: cleanCode,
        doctorToken: docToken,
        currentTokenNumber: 0,
        avgConsultMinutes: avgConsultMinutes.clamp(1, 60),
        isOpen: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return CounterCreateResult(counter: counter, doctorToken: docToken);
  }

  Future<Token> issueToken(
    Session session, {
    required int counterId,
    required String patientLabel,
  }) async {
    final cleanLabel = patientLabel.trim();
    if (cleanLabel.isEmpty || cleanLabel.length > 60) {
      throw ArgumentError('Patient label must be 1 to 60 characters.');
    }

    final token = await session.db.transaction((transaction) async {
      final counter = await Counter.db.findById(
        session,
        counterId,
        transaction: transaction,
      );
      if (counter == null || !counter.isOpen) {
        throw Exception('Counter is closed or not found.');
      }

      final latest = await Token.db.findFirstRow(
        session,
        where: (t) => t.counterId.equals(counterId),
        orderByList: (t) => [t.tokenNumber.desc()],
        transaction: transaction,
      );
      final nextNum = (latest?.tokenNumber ?? 0) + 1;

      return Token.db.insertRow(
        session,
        Token(
          counterId: counterId,
          tokenNumber: nextNum,
          patientLabel: cleanLabel,
          status: 'waiting',
          issuedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });

    await _broadcast(session, counterId);
    return token;
  }

  Future<Token?> callNext(
    Session session, {
    required int counterId,
    required String doctorToken,
  }) async {
    await _requireDoctor(session, counterId, doctorToken);

    final called = await session.db.transaction((transaction) async {
      final now = DateTime.now().toUtc();
      // Complete any currently called token so no token stays stuck or called twice.
      final active = await Token.db.find(
        session,
        where: (t) =>
            t.counterId.equals(counterId) & t.status.equals('called'),
        transaction: transaction,
      );
      for (final a in active) {
        await Token.db.updateRow(
          session,
          a.copyWith(status: 'done', completedAt: now),
          transaction: transaction,
        );
      }

      final nextWaiting = await Token.db.findFirstRow(
        session,
        where: (t) =>
            t.counterId.equals(counterId) & t.status.equals('waiting'),
        orderByList: (t) => [t.tokenNumber.asc()],
        transaction: transaction,
      );
      if (nextWaiting == null) return null;

      final updated = await Token.db.updateRow(
        session,
        nextWaiting.copyWith(status: 'called', calledAt: now),
        transaction: transaction,
      );
      final counter = await Counter.db.findById(
        session,
        counterId,
        transaction: transaction,
      );
      if (counter != null) {
        await Counter.db.updateRow(
          session,
          counter.copyWith(currentTokenNumber: updated.tokenNumber),
          transaction: transaction,
        );
      }
      return updated;
    });

    await _broadcast(session, counterId);
    return called;
  }

  Future<Token> markDone(
    Session session, {
    required int counterId,
    required String doctorToken,
    required int tokenId,
  }) async {
    await _requireDoctor(session, counterId, doctorToken);
    final token = await Token.db.findById(session, tokenId);
    if (token == null || token.counterId != counterId) {
      throw Exception('Token not found.');
    }
    final updated = await Token.db.updateRow(
      session,
      token.copyWith(status: 'done', completedAt: DateTime.now().toUtc()),
    );
    await _broadcast(session, counterId);
    return updated;
  }

  Future<Token> skipToken(
    Session session, {
    required int counterId,
    required String doctorToken,
    required int tokenId,
  }) async {
    await _requireDoctor(session, counterId, doctorToken);
    final token = await Token.db.findById(session, tokenId);
    if (token == null || token.counterId != counterId) {
      throw Exception('Token not found.');
    }
    final updated = await Token.db.updateRow(
      session,
      token.copyWith(status: 'skipped'),
    );
    await _broadcast(session, counterId);
    return updated;
  }

  Future<QueueBoardState> getBoard(Session session, int counterId) async {
    final counter = await Counter.db.findById(session, counterId);
    if (counter == null) throw Exception('Counter not found.');

    final waiting = await Token.db.find(
      session,
      where: (t) =>
          t.counterId.equals(counterId) & t.status.equals('waiting'),
      orderByList: (t) => [t.tokenNumber.asc()],
    );
    final called = await Token.db.findFirstRow(
      session,
      where: (t) =>
          t.counterId.equals(counterId) & t.status.equals('called'),
      orderByList: (t) => [t.tokenNumber.desc()],
    );
    final doneCount = await Token.db.count(
      session,
      where: (t) => t.counterId.equals(counterId) & t.status.equals('done'),
    );

    return QueueBoardState(
      counter: counter,
      calledToken: called,
      waitingTokens: waiting,
      estimatedWaitMinutes: waiting.length * counter.avgConsultMinutes,
      completedTodayCount: doneCount,
    );
  }

  Stream<QueueBoardState> watchBoard(Session session, int counterId) async* {
    yield await getBoard(session, counterId);
    final stream = session.messages.createStream<QueueBoardState>(
      _channel(counterId),
    );
    await for (final state in stream) {
      yield state;
    }
  }

  Future<void> _broadcast(Session session, int counterId) async {
    final board = await getBoard(session, counterId);
    await session.messages.postMessage(_channel(counterId), board);
  }

  Future<Counter> _requireDoctor(
    Session session,
    int counterId,
    String doctorToken,
  ) async {
    final counter = await Counter.db.findById(session, counterId);
    if (counter == null || counter.doctorToken != doctorToken) {
      throw Exception('Doctor permission required.');
    }
    return counter;
  }
}
