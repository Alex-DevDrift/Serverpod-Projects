import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'group_endpoint.dart';

/// Shared expenses, exact integer cent splits, balance calculation,
/// greedy debt simplification, and settlements.
class ExpenseEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _requireUserId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw Exception('Authentication required.');
    }
    return userId;
  }

  Future<ExpenseWithShares> create(
    Session session,
    int groupId,
    String payerId,
    String title,
    int amountCents,
    String splitType,
    List<String> participantIds, {
    Map<String, int>? customShares,
  }) async {
    final callerId = _requireUserId(session);
    await GroupEndpoint.requireMember(session, groupId, callerId);

    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 140) {
      throw Exception('Title must be between 1 and 140 characters.');
    }
    if (amountCents <= 0) {
      throw Exception('Expense amount must be greater than 0.');
    }
    if (splitType != 'equal' && splitType != 'custom') {
      throw Exception('Split type must be "equal" or "custom".');
    }

    final members = await GroupMember.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
    );
    final memberIds = members.map((m) => m.userId).toSet();
    if (!memberIds.contains(payerId)) {
      throw Exception('Payer must be a member of the group.');
    }

    final uniqueParticipants = participantIds.toSet().toList()..sort();
    if (uniqueParticipants.isEmpty) {
      throw Exception('At least one participant is required.');
    }
    for (final pid in uniqueParticipants) {
      if (!memberIds.contains(pid)) {
        throw Exception('All participants must be members of the group.');
      }
    }

    final Map<String, int> finalShares = {};
    if (splitType == 'equal') {
      final n = uniqueParticipants.length;
      final base = amountCents ~/ n;
      final remainder = amountCents % n;
      for (var i = 0; i < n; i++) {
        finalShares[uniqueParticipants[i]] = base + (i < remainder ? 1 : 0);
      }
    } else {
      if (customShares == null || customShares.isEmpty) {
        throw Exception('Custom shares are required for custom split.');
      }
      var sum = 0;
      for (final entry in customShares.entries) {
        if (!memberIds.contains(entry.key)) {
          throw Exception('All share owners must be members of the group.');
        }
        if (entry.value < 0) {
          throw Exception('Custom share cannot be negative.');
        }
        finalShares[entry.key] = entry.value;
        sum += entry.value;
      }
      if (sum != amountCents) {
        throw Exception(
          'Custom shares ($sum) must sum exactly to expense total ($amountCents).',
        );
      }
    }

    return session.db.transaction((transaction) async {
      final expense = await Expense.db.insertRow(
        session,
        Expense(
          groupId: groupId,
          payerId: payerId,
          title: cleanTitle,
          amountCents: amountCents,
          splitType: splitType,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );

      final insertedShares = <ExpenseShare>[];
      for (final entry in finalShares.entries) {
        final share = await ExpenseShare.db.insertRow(
          session,
          ExpenseShare(
            expenseId: expense.id!,
            userId: entry.key,
            shareCents: entry.value,
          ),
          transaction: transaction,
        );
        insertedShares.add(share);
      }

      return ExpenseWithShares(expense: expense, shares: insertedShares);
    });
  }

  Future<List<ExpenseWithShares>> list(Session session, int groupId) async {
    final callerId = _requireUserId(session);
    await GroupEndpoint.requireMember(session, groupId, callerId);

    final expenses = await Expense.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
      orderByList: (t) => [t.createdAt.desc()],
    );
    if (expenses.isEmpty) return [];

    final expenseIds = expenses.map((e) => e.id!).toSet();
    final allShares = await ExpenseShare.db.find(
      session,
      where: (t) => t.expenseId.inSet(expenseIds),
    );
    final sharesByExpense = <int, List<ExpenseShare>>{};
    for (final s in allShares) {
      sharesByExpense.putIfAbsent(s.expenseId, () => []).add(s);
    }

    return expenses
        .map(
          (e) => ExpenseWithShares(
            expense: e,
            shares: sharesByExpense[e.id!] ?? [],
          ),
        )
        .toList();
  }

  Future<GroupBalancesSummary> balances(Session session, int groupId) async {
    final callerId = _requireUserId(session);
    await GroupEndpoint.requireMember(session, groupId, callerId);

    final members = await GroupMember.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
    );
    final memberIds = members.map((m) => m.userId).toSet();
    final profiles = memberIds.isEmpty
        ? <UserProfile>[]
        : await UserProfile.db.find(
            session,
            where: (t) => t.userId.inSet(memberIds),
          );
    final nameByUser = <String, String>{
      for (final p in profiles) p.userId: p.displayName,
    };

    final netByUser = <String, int>{
      for (final m in members) m.userId: 0,
    };

    final expenses = await Expense.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
    );
    if (expenses.isNotEmpty) {
      final expenseIds = expenses.map((e) => e.id!).toSet();
      final shares = await ExpenseShare.db.find(
        session,
        where: (t) => t.expenseId.inSet(expenseIds),
      );
      for (final e in expenses) {
        netByUser[e.payerId] = (netByUser[e.payerId] ?? 0) + e.amountCents;
      }
      for (final s in shares) {
        netByUser[s.userId] = (netByUser[s.userId] ?? 0) - s.shareCents;
      }
    }

    final settlements = await Settlement.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
    );
    for (final st in settlements) {
      netByUser[st.fromUserId] = (netByUser[st.fromUserId] ?? 0) + st.amountCents;
      netByUser[st.toUserId] = (netByUser[st.toUserId] ?? 0) - st.amountCents;
    }

    final memberBalances = netByUser.entries
        .map(
          (e) => MemberBalance(
            userId: e.key,
            displayName: nameByUser[e.key] ?? e.key,
            netCents: e.value,
          ),
        )
        .toList()
      ..sort((a, b) => b.netCents.compareTo(a.netCents));

    // Greedy two-pointer debt simplification.
    final creditors = memberBalances
        .where((b) => b.netCents > 0)
        .map((b) => (id: b.userId, name: b.displayName, amt: b.netCents))
        .toList();
    final debtors = memberBalances
        .where((b) => b.netCents < 0)
        .map((b) => (id: b.userId, name: b.displayName, amt: -b.netCents))
        .toList();

    final transfers = <SimplifiedTransfer>[];
    var ci = 0;
    var di = 0;
    while (ci < creditors.length && di < debtors.length) {
      final cred = creditors[ci];
      final debt = debtors[di];
      final pay = cred.amt < debt.amt ? cred.amt : debt.amt;
      if (pay > 0) {
        transfers.add(
          SimplifiedTransfer(
            fromUserId: debt.id,
            fromName: debt.name,
            toUserId: cred.id,
            toName: cred.name,
            amountCents: pay,
          ),
        );
      }
      creditors[ci] = (id: cred.id, name: cred.name, amt: cred.amt - pay);
      debtors[di] = (id: debt.id, name: debt.name, amt: debt.amt - pay);
      if (creditors[ci].amt == 0) ci++;
      if (debtors[di].amt == 0) di++;
    }

    return GroupBalancesSummary(
      balances: memberBalances,
      transfers: transfers,
    );
  }

  Future<Settlement> settle(
    Session session,
    int groupId,
    String toUserId,
    int amountCents, {
    String note = '',
  }) async {
    final fromUserId = _requireUserId(session);
    await GroupEndpoint.requireMember(session, groupId, fromUserId);
    await GroupEndpoint.requireMember(session, groupId, toUserId);
    if (fromUserId == toUserId) {
      throw Exception('Cannot record a settlement to yourself.');
    }
    if (amountCents <= 0) {
      throw Exception('Settlement amount must be greater than 0.');
    }

    return session.db.transaction((transaction) async {
      return Settlement.db.insertRow(
        session,
        Settlement(
          groupId: groupId,
          fromUserId: fromUserId,
          toUserId: toUserId,
          amountCents: amountCents,
          note: note.trim(),
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
    });
  }

  Future<List<Settlement>> listSettlements(Session session, int groupId) async {
    final callerId = _requireUserId(session);
    await GroupEndpoint.requireMember(session, groupId, callerId);
    return Settlement.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }
}
