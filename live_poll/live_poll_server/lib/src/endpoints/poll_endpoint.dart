import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Live poll and quiz endpoint with server-enforced one-vote-per-participant,
/// local caching for vote counts, and real-time WebSocket result streams.
class PollEndpoint extends Endpoint {
  static String _randomToken(int length) {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random.secure();
    return List.generate(length, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  static String _cacheKey(int pollId) => 'poll_results_$pollId';
  static String _channel(int pollId) => 'poll_stream_$pollId';

  Poll _maskQuizAnswerIfOpen(Poll poll) {
    if (poll.isQuiz && poll.status == 'open') {
      return poll.copyWith(correctOptionId: null);
    }
    return poll;
  }

  Future<PollResults> _buildAndCacheResults(Session session, Poll poll) async {
    final options = await PollOption.db.find(
      session,
      where: (t) => t.pollId.equals(poll.id!),
      orderBy: (t) => t.sortOrder,
    );
    final total = options.fold<int>(0, (sum, o) => sum + o.voteCount);
    final results = PollResults(
      poll: _maskQuizAnswerIfOpen(poll),
      options: options,
      totalVotes: total,
    );
    await session.caches.local.put(
      _cacheKey(poll.id!),
      results,
      lifetime: const Duration(hours: 6),
    );
    return results;
  }

  Future<Poll> create(
    Session session,
    String question,
    List<String> optionLabels, {
    bool isQuiz = false,
    int? correctOptionIndex,
  }) async {
    final cleanQ = question.trim();
    if (cleanQ.isEmpty || cleanQ.length > 300) {
      throw Exception('Question must be between 1 and 300 characters.');
    }
    final cleanOptions =
        optionLabels.map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    if (cleanOptions.length < 2 || cleanOptions.length > 6) {
      throw Exception('Polls must have between 2 and 6 options.');
    }
    if (isQuiz &&
        (correctOptionIndex == null ||
            correctOptionIndex < 0 ||
            correctOptionIndex >= cleanOptions.length)) {
      throw Exception('Quiz mode requires a valid correct option.');
    }

    final now = DateTime.now().toUtc();
    var poll = await Poll.db.insertRow(
      session,
      Poll(
        question: cleanQ,
        code: _randomToken(6),
        hostSecret: _randomToken(16),
        status: 'open',
        isQuiz: isQuiz,
        correctOptionId: null,
        createdAt: now,
      ),
    );

    final insertedOptions = <PollOption>[];
    for (var i = 0; i < cleanOptions.length; i++) {
      final opt = await PollOption.db.insertRow(
        session,
        PollOption(
          pollId: poll.id!,
          label: cleanOptions[i],
          sortOrder: i,
          voteCount: 0,
        ),
      );
      insertedOptions.add(opt);
    }

    if (isQuiz && correctOptionIndex != null) {
      poll.correctOptionId = insertedOptions[correctOptionIndex].id;
      poll = await Poll.db.updateRow(session, poll);
    }

    await _buildAndCacheResults(session, poll);
    return poll;
  }

  Future<Participant> join(
    Session session,
    String code,
    String displayName, {
    String? participantToken,
  }) async {
    final cleanCode = code.trim().toUpperCase();
    final poll = await Poll.db.findFirstRow(
      session,
      where: (t) => t.code.equals(cleanCode),
    );
    if (poll == null) {
      throw Exception('Room code not found.');
    }

    final token = (participantToken != null && participantToken.trim().isNotEmpty)
        ? participantToken.trim()
        : _randomToken(12);

    final existing = await Participant.db.findFirstRow(
      session,
      where: (t) =>
          t.pollId.equals(poll.id!) & t.participantToken.equals(token),
    );
    if (existing != null) {
      return existing;
    }

    final name = displayName.trim().isEmpty
        ? 'Participant'
        : displayName.trim();
    return Participant.db.insertRow(
      session,
      Participant(
        pollId: poll.id!,
        participantToken: token,
        displayName: name,
        joinedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<PollResults> vote(
    Session session,
    String code,
    String participantToken,
    int optionId,
  ) async {
    final cleanCode = code.trim().toUpperCase();
    final poll = await Poll.db.findFirstRow(
      session,
      where: (t) => t.code.equals(cleanCode),
    );
    if (poll == null) {
      throw Exception('Room code not found.');
    }
    if (poll.status != 'open') {
      throw Exception('This poll is closed.');
    }

    final participant = await Participant.db.findFirstRow(
      session,
      where: (t) =>
          t.pollId.equals(poll.id!) &
          t.participantToken.equals(participantToken.trim()),
    );
    if (participant == null) {
      throw Exception('Participant not registered in this poll.');
    }

    final option = await PollOption.db.findById(session, optionId);
    if (option == null || option.pollId != poll.id) {
      throw Exception('Invalid poll option.');
    }

    final existingVote = await Vote.db.findFirstRow(
      session,
      where: (t) =>
          t.pollId.equals(poll.id!) & t.participantId.equals(participant.id!),
    );
    if (existingVote != null) {
      throw Exception('You have already voted in this poll.');
    }

    await Vote.db.insertRow(
      session,
      Vote(
        pollId: poll.id!,
        participantId: participant.id!,
        optionId: option.id!,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    option.voteCount += 1;
    await PollOption.db.updateRow(session, option);

    final results = await _buildAndCacheResults(session, poll);
    session.messages.postMessage(_channel(poll.id!), results);
    return results;
  }

  Future<PollResults> close(
    Session session,
    String code,
    String hostSecret,
  ) async {
    final cleanCode = code.trim().toUpperCase();
    final poll = await Poll.db.findFirstRow(
      session,
      where: (t) => t.code.equals(cleanCode),
    );
    if (poll == null) {
      throw Exception('Room code not found.');
    }
    if (poll.hostSecret != hostSecret.trim()) {
      throw Exception('Host authorization failed.');
    }

    poll.status = 'closed';
    final updated = await Poll.db.updateRow(session, poll);
    final results = await _buildAndCacheResults(session, updated);
    session.messages.postMessage(_channel(poll.id!), results);
    return results;
  }

  Future<PollResults> getResults(Session session, String code) async {
    final cleanCode = code.trim().toUpperCase();
    final poll = await Poll.db.findFirstRow(
      session,
      where: (t) => t.code.equals(cleanCode),
    );
    if (poll == null) {
      throw Exception('Room code not found.');
    }

    final cached = await session.caches.local.get<PollResults>(_cacheKey(poll.id!));
    if (cached != null) {
      return cached;
    }
    return _buildAndCacheResults(session, poll);
  }

  Stream<PollResults> streamResults(Session session, String code) async* {
    final initial = await getResults(session, code);
    yield initial;
    yield* session.messages.createStream<PollResults>(
      _channel(initial.poll.id!),
    );
  }
}
