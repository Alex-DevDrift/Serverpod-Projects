import 'package:expense_splitter_client/expense_splitter_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class ExpenseRepository {
  Future<UserProfile> getProfile();
  Future<void> signOut();

  Future<List<ExpenseGroup>> myGroups();
  Future<ExpenseGroup> createGroup(String name, String description);
  Future<ExpenseGroup> joinByInviteCode(String inviteCode);
  Future<List<GroupMember>> listMembers(int groupId);

  Future<List<ExpenseWithShares>> listExpenses(int groupId);
  Future<ExpenseWithShares> createExpense({
    required int groupId,
    required String payerId,
    required String title,
    required int amountCents,
    required String splitType,
    required List<String> participantIds,
    Map<String, int>? customShares,
  });
  Future<GroupBalancesSummary> getBalances(int groupId);
  Future<Settlement> settle(
    int groupId,
    String toUserId,
    int amountCents, {
    String note = '',
  });
  Future<List<Settlement>> listSettlements(int groupId);
}

class ServerpodExpenseRepository implements ExpenseRepository {
  final Client client;
  ServerpodExpenseRepository(this.client);

  @override
  Future<UserProfile> getProfile() => client.profile.getProfile();

  @override
  Future<void> signOut() => client.auth.signOutDevice();

  @override
  Future<List<ExpenseGroup>> myGroups() => client.group.myGroups();

  @override
  Future<ExpenseGroup> createGroup(String name, String description) =>
      client.group.createGroup(name, description);

  @override
  Future<ExpenseGroup> joinByInviteCode(String inviteCode) =>
      client.group.joinByInviteCode(inviteCode);

  @override
  Future<List<GroupMember>> listMembers(int groupId) =>
      client.group.listMembers(groupId);

  @override
  Future<List<ExpenseWithShares>> listExpenses(int groupId) =>
      client.expense.list(groupId);

  @override
  Future<ExpenseWithShares> createExpense({
    required int groupId,
    required String payerId,
    required String title,
    required int amountCents,
    required String splitType,
    required List<String> participantIds,
    Map<String, int>? customShares,
  }) =>
      client.expense.create(
        groupId,
        payerId,
        title,
        amountCents,
        splitType,
        participantIds,
        customShares: customShares,
      );

  @override
  Future<GroupBalancesSummary> getBalances(int groupId) =>
      client.expense.balances(groupId);

  @override
  Future<Settlement> settle(
    int groupId,
    String toUserId,
    int amountCents, {
    String note = '',
  }) =>
      client.expense.settle(groupId, toUserId, amountCents, note: note);

  @override
  Future<List<Settlement>> listSettlements(int groupId) =>
      client.expense.listSettlements(groupId);
}
