import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:live_poll/screens/poll_screens.dart';
import 'package:live_poll/services/poll_repository.dart';
import 'package:live_poll/theme/app_theme.dart';
import 'package:live_poll_client/live_poll_client.dart';

class FakePollRepository implements PollRepository {
  Poll _poll = Poll(
    id: 1,
    question: 'Best language?',
    code: 'ROOM42',
    hostSecret: 'HOSTKEY',
    status: 'open',
    isQuiz: false,
    createdAt: DateTime.utc(2026, 1, 1),
  );
  final List<PollOption> _options = [
    PollOption(id: 1, pollId: 1, label: 'Dart', sortOrder: 0, voteCount: 0),
    PollOption(id: 2, pollId: 1, label: 'Rust', sortOrder: 1, voteCount: 0),
  ];
  final _ctrl = StreamController<PollResults>.broadcast();

  @override
  Future<Poll> createPoll({
    required String question,
    required List<String> options,
    required bool isQuiz,
    int? correctOptionIndex,
  }) async =>
      _poll;

  @override
  Future<Participant> joinPoll(String code, String displayName) async => Participant(
        id: 1,
        pollId: 1,
        participantToken: 'PTOKEN',
        displayName: displayName,
        joinedAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<PollResults> vote(String code, String participantToken, int optionId) async {
    final idx = _options.indexWhere((o) => o.id == optionId);
    _options[idx].voteCount += 1;
    final res = PollResults(poll: _poll, options: List.from(_options), totalVotes: 1);
    _ctrl.add(res);
    return res;
  }

  @override
  Future<PollResults> closePoll(String code, String hostSecret) async {
    _poll = _poll.copyWith(status: 'closed');
    return getResults(code);
  }

  @override
  Future<PollResults> getResults(String code) async => PollResults(
        poll: _poll,
        options: List.from(_options),
        totalVotes: _options.fold(0, (s, o) => s + o.voteCount),
      );

  @override
  Stream<PollResults> streamResults(String code) => _ctrl.stream;
}

void main() {
  testWidgets('Join poll room and cast vote updates results', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: PollHomeScreen(repository: FakePollRepository()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Join with Code'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Room Code'), 'ROOM42');
    await tester.tap(find.text('Join Room'));
    await tester.pumpAndSettle();

    expect(find.text('Best language?'), findsOneWidget);
    await tester.tap(find.text('Dart'));
    await tester.pumpAndSettle();

    expect(find.text('1 (100%)'), findsOneWidget);
  });
}
