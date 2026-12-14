import 'package:library_lending_server/src/future_calls/overdue_flag_call.dart';
import 'package:library_lending_server/src/generated/protocol.dart';
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Item and Loan endpoints', (sessionBuilder, endpoints) {
    final librarian = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('lib-101', {}),
    );
    final member1 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('mem-102', {}),
    );
    final member2 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('mem-103', {}),
    );

    test('copies never go below zero, duplicate issue rejected, return & overdue work', () async {
      await endpoints.profile.updateProfile(
        librarian,
        'Librarian 101',
        role: 'librarian',
      );
      await endpoints.profile.getProfile(member1);

      // Member cannot create item.
      await expectLater(
        endpoints.item.create(member1, 'Unauthorized', 'Book', 'Desc', 1),
        throwsException,
      );

      final item = await endpoints.item.create(
        librarian,
        'Clean Architecture',
        'Book',
        'Software engineering book',
        1,
      );

      // Issue 1st copy to member1.
      final loan1 = await endpoints.loan.issue(
        librarian,
        item.id!,
        'mem-102',
        loanDays: 7,
      );
      final afterIssue = await endpoints.item.list(member1, search: 'Clean');
      expect(afterIssue.first.availableCopies, 0);

      // Same copy cannot be issued again (to member1 or member2).
      await expectLater(
        endpoints.loan.issue(librarian, item.id!, 'mem-102', loanDays: 7),
        throwsException,
      );
      await expectLater(
        endpoints.loan.issue(librarian, item.id!, 'mem-103', loanDays: 7),
        throwsException,
      );

      // Simulate due date passing -> OverdueFlagCall marks loan overdue.
      final session = librarian.build();
      try {
        loan1.dueAt = DateTime.now().toUtc().subtract(const Duration(hours: 1));
        await Loan.db.updateRow(session, loan1);
        await OverdueFlagCall().invoke(
          session,
          OverdueFlagPayload(loanId: loan1.id!),
        );
      } finally {
        await session.close();
      }

      final overdueList = await endpoints.loan.overdue(librarian);
      expect(overdueList.length, 1);
      expect(overdueList.first.isOverdue, isTrue);

      // Return item -> availableCopies returns to 1 and overdue list clears.
      await endpoints.loan.returnItem(librarian, loan1.id!);
      final afterReturn = await endpoints.item.list(member1, search: 'Clean');
      expect(afterReturn.first.availableCopies, 1);
      final overdueAfter = await endpoints.loan.overdue(librarian);
      expect(overdueAfter, isEmpty);
    });
  });
}
