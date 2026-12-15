import 'package:budget_tracker_client/budget_tracker_client.dart';

abstract class BudgetRepository {
  Future<List<Category>> listCategories();
  Future<Category> createCategory({
    required String name,
    required String kind,
  });
  Future<Budget> setMonthlyBudget({
    required int categoryId,
    required int year,
    required int month,
    required int limitCents,
  });
  Future<BudgetEntry> addEntry({
    required int categoryId,
    required int amountCents,
    required String note,
    DateTime? occurredAt,
  });
  Future<List<BudgetEntry>> listEntries({
    required int year,
    required int month,
  });
  Future<MonthlySummary> monthlySummary({
    required int year,
    required int month,
  });
}

class ServerpodBudgetRepository implements BudgetRepository {
  ServerpodBudgetRepository(this.client);

  final Client client;

  @override
  Future<List<Category>> listCategories() => client.budget.listCategories();

  @override
  Future<Category> createCategory({
    required String name,
    required String kind,
  }) =>
      client.budget.createCategory(name: name, kind: kind);

  @override
  Future<Budget> setMonthlyBudget({
    required int categoryId,
    required int year,
    required int month,
    required int limitCents,
  }) =>
      client.budget.setMonthlyBudget(
        categoryId: categoryId,
        year: year,
        month: month,
        limitCents: limitCents,
      );

  @override
  Future<BudgetEntry> addEntry({
    required int categoryId,
    required int amountCents,
    required String note,
    DateTime? occurredAt,
  }) =>
      client.budget.addEntry(
        categoryId: categoryId,
        amountCents: amountCents,
        note: note,
        occurredAt: occurredAt,
      );

  @override
  Future<List<BudgetEntry>> listEntries({
    required int year,
    required int month,
  }) =>
      client.budget.listEntries(year: year, month: month);

  @override
  Future<MonthlySummary> monthlySummary({
    required int year,
    required int month,
  }) =>
      client.budget.monthlySummary(year: year, month: month);
}
