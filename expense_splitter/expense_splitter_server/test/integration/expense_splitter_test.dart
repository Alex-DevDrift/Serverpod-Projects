import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Group and Expense endpoints', (sessionBuilder, endpoints) {
    const idA = '11111111-1111-1111-1111-111111111111';
    const idB = '22222222-2222-2222-2222-222222222222';
    const idC = '33333333-3333-3333-3333-333333333333';
    const idOutsider = '44444444-4444-4444-4444-444444444444';

    final userA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(idA, {}),
    );
    final userB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(idB, {}),
    );
    final userC = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(idC, {}),
    );
    final outsider = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(idOutsider, {}),
    );

    test('equal split sums exactly, balances net to zero, and settlement clears debt', () async {
      final group = await endpoints.group.createGroup(
        userA,
        'Roommates 204',
        'Shared groceries and utilities',
      );
      await endpoints.group.joinByInviteCode(userB, group.inviteCode);
      await endpoints.group.joinByInviteCode(userC, group.inviteCode);

      // 1000 cents split among 3 people -> 334 + 333 + 333 = 1000.
      final created = await endpoints.expense.create(
        userA,
        group.id!,
        idA,
        'Groceries',
        1000,
        'equal',
        [idA, idB, idC],
      );
      final shareSum = created.shares.fold<int>(0, (s, x) => s + x.shareCents);
      expect(shareSum, 1000);

      final summary = await endpoints.expense.balances(userA, group.id!);
      final netSum = summary.balances.fold<int>(0, (s, b) => s + b.netCents);
      expect(netSum, 0);
      expect(summary.transfers.length, 2);

      // B and C settle their exact shares to A.
      for (final t in summary.transfers) {
        final actor = t.fromUserId == idB ? userB : userC;
        await endpoints.expense.settle(
          actor,
          group.id!,
          idA,
          t.amountCents,
          note: 'Settled',
        );
      }

      final afterSettle = await endpoints.expense.balances(userA, group.id!);
      expect(afterSettle.transfers, isEmpty);
      for (final b in afterSettle.balances) {
        expect(b.netCents, 0);
      }
    });

    test('custom split rejected if shares do not sum to total', () async {
      final group = await endpoints.group.createGroup(
        userA,
        'Trip Group',
        'Weekend bus & snacks',
      );
      await endpoints.group.joinByInviteCode(userB, group.inviteCode);

      await expectLater(
        endpoints.expense.create(
          userA,
          group.id!,
          idA,
          'Snacks',
          500,
          'custom',
          [idA, idB],
          customShares: {idA: 200, idB: 250},
        ),
        throwsException,
      );

      final valid = await endpoints.expense.create(
        userA,
        group.id!,
        idA,
        'Snacks',
        500,
        'custom',
        [idA, idB],
        customShares: {idA: 200, idB: 300},
      );
      expect(valid.expense.amountCents, 500);
    });

    test('non-member cannot see group expenses, balances, or settlements', () async {
      final group = await endpoints.group.createGroup(
        userA,
        'Private Team',
        'Team lunch',
      );
      await endpoints.expense.create(
        userA,
        group.id!,
        idA,
        'Lunch',
        1200,
        'equal',
        [idA],
      );

      await expectLater(
        endpoints.expense.list(outsider, group.id!),
        throwsException,
      );
      await expectLater(
        endpoints.expense.balances(outsider, group.id!),
        throwsException,
      );
      await expectLater(
        endpoints.expense.listSettlements(outsider, group.id!),
        throwsException,
      );
    });
  });
}
