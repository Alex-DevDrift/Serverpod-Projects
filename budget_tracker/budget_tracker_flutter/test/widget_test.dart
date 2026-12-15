import 'package:budget_tracker/screens/budget_home_screen.dart';
import 'package:budget_tracker/services/budget_repository.dart';
import 'package:budget_tracker/theme/app_theme.dart';
import 'package:budget_tracker_client/budget_tracker_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeBudgetRepository implements BudgetRepository {
  final List<Category> _cats = [];
  final List<BudgetEntry> _entries = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<Category> createCategory({
    required String name,
    required String kind,
  }) async {
    final c = Category(
      id: _cats.length + 1,
      ownerId: _userId,
      name: name,
      kind: kind,
      createdAt: DateTime.utc(2026, 12, 1),
    );
    _cats.add(c);
    return c;
  }

  @override
  Future<List<Category>> listCategories() async => List.of(_cats);

  @override
  Future<Budget> setMonthlyBudget({
    required int categoryId,
    required int year,
    required int month,
    required int limitCents,
  }) async =>
      Budget(
        id: 1,
        ownerId: _userId,
        categoryId: categoryId,
        year: year,
        month: month,
        limitCents: limitCents,
        updatedAt: DateTime.utc(2026, 12, 1),
      );

  @override
  Future<BudgetEntry> addEntry({
    required int categoryId,
    required int amountCents,
    required String note,
    DateTime? occurredAt,
  }) async {
    final cat = _cats.firstWhere((c) => c.id == categoryId);
    final e = BudgetEntry(
      id: _entries.length + 1,
      ownerId: _userId,
      categoryId: categoryId,
      kind: cat.kind,
      amountCents: amountCents,
      note: note,
      occurredAt: occurredAt ?? DateTime.utc(2026, 12, 1),
      createdAt: DateTime.utc(2026, 12, 1),
    );
    _entries.add(e);
    return e;
  }

  @override
  Future<List<BudgetEntry>> listEntries({
    required int year,
    required int month,
  }) async =>
      List.of(_entries);

  @override
  Future<MonthlySummary> monthlySummary({
    required int year,
    required int month,
  }) async {
    var inc = 0;
    var exp = 0;
    for (final e in _entries) {
      if (e.kind == 'income') {
        inc += e.amountCents;
      } else {
        exp += e.amountCents;
      }
    }
    return MonthlySummary(
      year: year,
      month: month,
      totalIncomeCents: inc,
      totalExpenseCents: exp,
      netCents: inc - exp,
      overBudgetCategories: const [],
    );
  }
}

void main() {
  testWidgets('Add expense entry in integer cents and update summary', (
    tester,
  ) async {
    final repo = _FakeBudgetRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: BudgetHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Category'),
      'Groceries',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Amount (cents/paise)'),
      '1250',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Note'),
      'Market run',
    );
    await tester.tap(find.text('Save Entry'));
    await tester.pumpAndSettle();

    expect(find.text('Market run'), findsOneWidget);
    expect(find.textContaining('Expense: 12.50'), findsOneWidget);
  });
}
