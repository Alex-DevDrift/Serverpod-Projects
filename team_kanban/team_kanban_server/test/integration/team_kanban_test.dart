import 'dart:async';

import 'package:serverpod_test/serverpod_test.dart';
import 'package:team_kanban_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Board and Card endpoints', (sessionBuilder, endpoints) {
    final owner = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('owner-101', {}),
    );
    final member = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('mem-102', {}),
    );
    final outsider = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('out-999', {}),
    );

    test('live board stream, move card order persistence, comments, and non-member rejection', () async {
      final board = await endpoints.board.createBoard(
        owner,
        'Sprint 1',
        'Team tasks',
      );
      await endpoints.board.joinByInviteCode(member, board.inviteCode);

      // Non-member cannot open board or stream.
      await expectLater(
        endpoints.board.getSnapshot(outsider, board.id!),
        throwsException,
      );
      await expectLater(
        endpoints.board.streamBoard(outsider, board.id!).first,
        throwsException,
      );

      // Member subscribes to live board stream.
      final events = <BoardSnapshot>[];
      final sub = endpoints.board
          .streamBoard(member, board.id!)
          .listen(events.add);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(events.length, 1);
      final todoCol = events.first.columns[0];
      final doingCol = events.first.columns[1];

      // Owner creates 2 cards in To Do.
      final c1 = await endpoints.card.createCard(
        owner,
        board.id!,
        todoCol.id!,
        'Design schema',
        'YAML models',
      );
      final c2 = await endpoints.card.createCard(
        owner,
        board.id!,
        todoCol.id!,
        'Build UI',
        'Flutter screens',
      );

      // Move c1 to Doing at position 0 -> stream receives update.
      await endpoints.card.moveCard(owner, c1.id!, doingCol.id!, 0);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(events.length, greaterThanOrEqualTo(3));

      // Reload snapshot and verify order & column persisted.
      final reloaded = await endpoints.board.getSnapshot(member, board.id!);
      final doingCards = reloaded.cards
          .where((c) => c.columnId == doingCol.id)
          .toList();
      expect(doingCards.length, 1);
      expect(doingCards.first.id, c1.id);
      expect(doingCards.first.sortOrder, 0);

      // Comments work for board members.
      await endpoints.card.addComment(member, c2.id!, 'Starting this today');
      final comments = await endpoints.card.listComments(owner, c2.id!);
      expect(comments.length, 1);
      expect(comments.first.body, 'Starting this today');

      await sub.cancel();
    });
  });
}
