import 'package:expense_splitter/screens/expense_home_screen.dart';
import 'package:expense_splitter/services/expense_repository.dart';
import 'package:expense_splitter/theme/app_theme.dart';
import 'package:expense_splitter_client/expense_splitter_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeExpenseRepository implements ExpenseRepository {
  final List<ExpenseGroup> _groups = [
    ExpenseGroup(
      id: 1,
      name: 'Roommates 204',
      description: 'Shared bills',
      inviteCode: 'ROOM204',
      createdByUserId: 'u1',
      createdAt: DateTime.utc(2026, 1, 1),
    ),
  ];
  final List<ExpenseWithShares> _expenses = [];

  @override
  Future<UserProfile> getProfile() async => UserProfile(
        userId: 'u1',
        displayName: 'Member 104',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
      );
  @override
  Future<void> signOut() async {}
  @override
  Future<List<ExpenseGroup>> myGroups() async => _groups;
  @override
  Future<ExpenseGroup> createGroup(String name, String description) async => _groups.first;
  @override
  Future<ExpenseGroup> joinByInviteCode(String inviteCode) async => _groups.first;
  @override
  Future<List<GroupMember>> listMembers(int groupId) async => [
        GroupMember(groupId: 1, userId: 'u1', role: 'admin', joinedAt: DateTime.utc(2026, 1, 1)),
        GroupMember(groupId: 1, userId: 'u2', role: 'member', joinedAt: DateTime.utc(2026, 1, 1)),
      ];
  @override
  Future<List<ExpenseWithShares>> listExpenses(int groupId) async => _expenses;
  @override
  Future<ExpenseWithShares> createExpense({
    required int groupId,
    required String payerId,
    required String title,
    required int amountCents,
    required String splitType,
    required List<String> participantIds,
    Map<String, int>? customShares,
  }) async {
    final e = ExpenseWithShares(
      expense: Expense(
        id: 1,
        groupId: groupId,
        payerId: payerId,
        title: title,
        amountCents: amountCents,
        splitType: splitType,
        createdAt: DateTime.utc(2026, 1, 1),
      ),
      shares: [
        ExpenseShare(expenseId: 1, userId: 'u1', shareCents: 500),
        ExpenseShare(expenseId: 1, userId: 'u2', shareCents: 500),
      ],
    );
    _expenses.add(e);
    return e;
  }

  @override
  Future<GroupBalancesSummary> getBalances(int groupId) async => GroupBalancesSummary(
        balances: [
          MemberBalance(userId: 'u1', displayName: 'Member 104', netCents: _expenses.isEmpty ? 0 : 500),
          MemberBalance(userId: 'u2', displayName: 'Member 105', netCents: _expenses.isEmpty ? 0 : -500),
        ],
        transfers: _expenses.isEmpty
            ? []
            : [
                SimplifiedTransfer(
                  fromUserId: 'u2',
                  fromName: 'Member 105',
                  toUserId: 'u1',
                  toName: 'Member 104',
                  amountCents: 500,
                ),
              ],
      );

  @override
  Future<Settlement> settle(int groupId, String toUserId, int amountCents, {String note = ''}) async =>
      throw UnimplementedError();
  @override
  Future<List<Settlement>> listSettlements(int groupId) async => [];
}

void main() {
  testWidgets('Open group, add expense, and view simplified balances', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: ExpenseHomeScreen(repository: FakeExpenseRepository()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Roommates 204'));
    await tester.pumpAndSettle();

    expect(find.text('All settled up!'), findsOneWidget);

    await tester.tap(find.text('Add Expense'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Title'), 'Groceries');
    await tester.enterText(find.widgetWithText(TextField, 'Amount (cents / paise)'), '1000');
    await tester.tap(find.text('Save Expense'));
    await tester.pumpAndSettle();

    expect(find.text('Member 105 pays Member 104'), findsOneWidget);
  });
}
