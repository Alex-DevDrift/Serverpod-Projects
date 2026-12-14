import 'dart:async';

import 'package:live_poll_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Poll endpoint', (sessionBuilder, endpoints) {
    test('wrong room code rejects join', () async {
      await expectLater(
        endpoints.poll.join(sessionBuilder, 'BAD999', 'Member 101'),
        throwsException,
      );
    });

    test('create, join, vote, reject double vote, stream live update, and close quiz', () async {
      final poll = await endpoints.poll.create(
        sessionBuilder,
        'Which framework powers this backend?',
        ['Django', 'Serverpod', 'Rails'],
        isQuiz: true,
        correctOptionIndex: 1,
      );
      expect(poll.code.length, 6);
      expect(poll.status, 'open');

      // Subscribe to live results stream (simulating a second window).
      final streamEvents = <PollResults>[];
      final sub = endpoints.poll
          .streamResults(sessionBuilder, poll.code)
          .listen(streamEvents.add);
      await Future<void>.delayed(const Duration(milliseconds: 100));

      expect(streamEvents.length, 1);
      // While open, correctOptionId must be hidden in public results.
      expect(streamEvents.first.poll.correctOptionId, isNull);
      final serverpodOptionId = streamEvents.first.options[1].id!;

      // Participant 1 joins and votes.
      final p1 = await endpoints.poll.join(sessionBuilder, poll.code, 'Member 101');
      final afterVote = await endpoints.poll.vote(
        sessionBuilder,
        poll.code,
        p1.participantToken,
        serverpodOptionId,
      );
      expect(afterVote.totalVotes, 1);
      expect(afterVote.options[1].voteCount, 1);

      // Stream should receive the live update.
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(streamEvents.length, greaterThanOrEqualTo(2));
      expect(streamEvents.last.totalVotes, 1);

      // Double voting by same participant is rejected.
      await expectLater(
        endpoints.poll.vote(
          sessionBuilder,
          poll.code,
          p1.participantToken,
          serverpodOptionId,
        ),
        throwsException,
      );

      // Wrong hostSecret cannot close poll.
      await expectLater(
        endpoints.poll.close(sessionBuilder, poll.code, 'WRONG_SECRET'),
        throwsException,
      );

      // Host closes poll -> quiz reveals correctOptionId.
      final closed = await endpoints.poll.close(
        sessionBuilder,
        poll.code,
        poll.hostSecret,
      );
      expect(closed.poll.status, 'closed');
      expect(closed.poll.correctOptionId, serverpodOptionId);

      // Closed poll accepts no new votes.
      final p2 = await endpoints.poll.join(sessionBuilder, poll.code, 'Member 102');
      await expectLater(
        endpoints.poll.vote(
          sessionBuilder,
          poll.code,
          p2.participantToken,
          serverpodOptionId,
        ),
        throwsException,
      );

      await sub.cancel();
    });
  });
}
