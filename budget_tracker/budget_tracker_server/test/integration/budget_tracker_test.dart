import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given BudgetEndpoint', (sessionBuilder, endpoints) {
    final userAId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final userBId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final sessionA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userAId.toString(),
        <Scope>{},
      ),
    );
    final sessionB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userBId.toString(),
        <Scope>{},
      ),
    );

    test('integer cents reconcile, over-budget flagged, owner isolation', () async {
      final salary = await endpoints.budget.createCategory(
        sessionA,
        name: 'Salary',
        kind: 'income',
      );
      final food = await endpoints.budget.createCategory(
        sessionA,
        name: 'Groceries',
        kind: 'expense',
      );

      await endpoints.budget.setMonthlyBudget(
        sessionA,
        categoryId: food.id!,
        year: 2026,
        month: 12,
        limitCents: 10000,
      );

      await endpoints.budget.addEntry(
        sessionA,
        categoryId: salary.id!,
        amountCents: 50000,
        note: 'Monthly stipend',
        occurredAt: DateTime.utc(2026, 12, 5),
      );
      await endpoints.budget.addEntry(
        sessionA,
        categoryId: food.id!,
        amountCents: 12500,
        note: 'Weekly market',
        occurredAt: DateTime.utc(2026, 12, 6),
      );

      final summary = await endpoints.budget.monthlySummary(
        sessionA,
        year: 2026,
        month: 12,
      );
      expect(summary.totalIncomeCents, 50000);
      expect(summary.totalExpenseCents, 12500);
      expect(summary.netCents, 37500);
      expect(summary.overBudgetCategories, contains('Groceries'));

      final csv = await endpoints.budget.exportCsv(
        sessionA,
        year: 2026,
        month: 12,
      );
      expect(csv, contains('50000'));
      expect(csv, contains('12500'));

      // User B cannot see User A's categories or add entries to them.
      expect(await endpoints.budget.listCategories(sessionB), isEmpty);
      await expectLater(
        endpoints.budget.addEntry(
          sessionB,
          categoryId: food.id!,
          amountCents: 500,
          note: 'Unauthorized',
        ),
        throwsException,
      );
    });
  });
}
