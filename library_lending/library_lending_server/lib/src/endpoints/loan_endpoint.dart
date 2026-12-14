import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class LoanEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<Loan> issue(
    Session session,
    int itemId,
    String memberId, {
    int loanDays = 14,
  }) async {
    final librarianId = ProfileEndpoint.requireUserId(session);
    await ProfileEndpoint.requireLibrarian(session, librarianId);
    if (loanDays < 1 || loanDays > 90) {
      throw Exception('Loan days must be between 1 and 90.');
    }

    final loan = await session.db.transaction((transaction) async {
      final item = await Item.db.findById(
        session,
        itemId,
        transaction: transaction,
      );
      if (item == null) {
        throw Exception('Item not found.');
      }

      final activeCount = await Loan.db.count(
        session,
        where: (t) => t.itemId.equals(itemId) & t.returnedAt.equals(null),
        transaction: transaction,
      );
      if (activeCount >= item.totalCopies) {
        throw Exception('No copies available for this item.');
      }

      final duplicate = await Loan.db.findFirstRow(
        session,
        where: (t) =>
            t.itemId.equals(itemId) &
            t.memberId.equals(memberId) &
            t.returnedAt.equals(null),
        transaction: transaction,
      );
      if (duplicate != null) {
        throw Exception('Member already has an active loan for this item.');
      }

      final now = DateTime.now().toUtc();
      return Loan.db.insertRow(
        session,
        Loan(
          itemId: itemId,
          memberId: memberId,
          issuedByUserId: librarianId,
          issuedAt: now,
          dueAt: now.add(Duration(days: loanDays)),
          returnedAt: null,
          isOverdue: false,
        ),
        transaction: transaction,
      );
    });

    await session.serverpod.futureCalls
        .callAtTime(loan.dueAt, identifier: 'loan_overdue_${loan.id}')
        .overdueFlagCall
        .invoke(OverdueFlagPayload(loanId: loan.id!));

    return loan;
  }

  Future<Loan> returnItem(Session session, int loanId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    await ProfileEndpoint.requireLibrarian(session, userId);

    final loan = await Loan.db.findById(session, loanId);
    if (loan == null) {
      throw Exception('Loan not found.');
    }
    if (loan.returnedAt != null) {
      throw Exception('Item is already returned.');
    }
    loan.returnedAt = DateTime.now().toUtc();
    loan.isOverdue = false;
    return Loan.db.updateRow(session, loan);
  }

  Future<List<Loan>> myLoans(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    return Loan.db.find(
      session,
      where: (t) => t.memberId.equals(userId),
      orderByList: (t) => [t.issuedAt.desc()],
    );
  }

  Future<List<Loan>> overdue(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    await ProfileEndpoint.requireLibrarian(session, userId);

    final now = DateTime.now().toUtc();
    return Loan.db.find(
      session,
      where: (t) =>
          t.returnedAt.equals(null) &
          (t.isOverdue.equals(true) | (t.dueAt < now)),
      orderBy: (t) => t.dueAt,
    );
  }
}
