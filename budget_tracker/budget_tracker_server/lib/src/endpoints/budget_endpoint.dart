import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class BudgetEndpoint extends Endpoint {
  Future<Category> createCategory(
    Session session, {
    required String name,
    required String kind,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 60) {
      throw ArgumentError('Category name must be 1 to 60 characters.');
    }
    if (kind != 'income' && kind != 'expense') {
      throw ArgumentError('Kind must be "income" or "expense".');
    }
    return Category.db.insertRow(
      session,
      Category(
        ownerId: userId,
        name: cleanName,
        kind: kind,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Category>> listCategories(Session session) async {
    final userId = requireAuthUserId(session);
    return Category.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.name.asc()],
    );
  }

  Future<Budget> setMonthlyBudget(
    Session session, {
    required int categoryId,
    required int year,
    required int month,
    required int limitCents,
  }) async {
    final userId = requireAuthUserId(session);
    if (limitCents <= 0) {
      throw ArgumentError('Budget limit must be positive integer cents.');
    }
    if (month < 1 || month > 12) {
      throw ArgumentError('Month must be 1..12.');
    }
    final cat = await Category.db.findById(session, categoryId);
    if (cat == null || cat.ownerId != userId) {
      throw Exception('Category not found.');
    }

    final existing = await Budget.db.findFirstRow(
      session,
      where: (t) =>
          t.ownerId.equals(userId) &
          t.categoryId.equals(categoryId) &
          t.year.equals(year) &
          t.month.equals(month),
    );
    final now = DateTime.now().toUtc();
    if (existing != null) {
      return Budget.db.updateRow(
        session,
        existing.copyWith(limitCents: limitCents, updatedAt: now),
      );
    }
    return Budget.db.insertRow(
      session,
      Budget(
        ownerId: userId,
        categoryId: categoryId,
        year: year,
        month: month,
        limitCents: limitCents,
        updatedAt: now,
      ),
    );
  }

  Future<BudgetEntry> addEntry(
    Session session, {
    required int categoryId,
    required int amountCents,
    required String note,
    DateTime? occurredAt,
  }) async {
    final userId = requireAuthUserId(session);
    if (amountCents <= 0) {
      throw ArgumentError('Amount must be > 0 integer cents.');
    }
    final cat = await Category.db.findById(session, categoryId);
    if (cat == null || cat.ownerId != userId) {
      throw Exception('Category not found.');
    }
    final now = DateTime.now().toUtc();
    return BudgetEntry.db.insertRow(
      session,
      BudgetEntry(
        ownerId: userId,
        categoryId: categoryId,
        kind: cat.kind,
        amountCents: amountCents,
        note: note.trim(),
        occurredAt: (occurredAt ?? now).toUtc(),
        createdAt: now,
      ),
    );
  }

  Future<List<BudgetEntry>> listEntries(
    Session session, {
    required int year,
    required int month,
  }) async {
    final userId = requireAuthUserId(session);
    final start = DateTime.utc(year, month, 1);
    final end = month == 12
        ? DateTime.utc(year + 1, 1, 1)
        : DateTime.utc(year, month + 1, 1);
    return BudgetEntry.db.find(
      session,
      where: (t) =>
          t.ownerId.equals(userId) &
          t.occurredAt.greaterOrEquals(start) &
          t.occurredAt.lessThan(end),
      orderByList: (t) => [t.occurredAt.desc()],
    );
  }

  Future<MonthlySummary> monthlySummary(
    Session session, {
    required int year,
    required int month,
  }) async {
    final userId = requireAuthUserId(session);
    final entries = await listEntries(session, year: year, month: month);
    final categories = await listCategories(session);
    final catNames = {
      for (final c in categories)
        if (c.id != null) c.id!: c.name,
    };

    var income = 0;
    var expense = 0;
    final spentByCat = <int, int>{};
    for (final e in entries) {
      if (e.kind == 'income') {
        income += e.amountCents;
      } else {
        expense += e.amountCents;
        spentByCat[e.categoryId] = (spentByCat[e.categoryId] ?? 0) + e.amountCents;
      }
    }

    final budgets = await Budget.db.find(
      session,
      where: (t) =>
          t.ownerId.equals(userId) &
          t.year.equals(year) &
          t.month.equals(month),
    );
    final over = <String>[];
    for (final b in budgets) {
      final spent = spentByCat[b.categoryId] ?? 0;
      if (spent > b.limitCents) {
        over.add(catNames[b.categoryId] ?? 'Category #${b.categoryId}');
      }
    }

    return MonthlySummary(
      year: year,
      month: month,
      totalIncomeCents: income,
      totalExpenseCents: expense,
      netCents: income - expense,
      overBudgetCategories: over,
    );
  }

  Future<String> exportCsv(
    Session session, {
    required int year,
    required int month,
  }) async {
    final entries = await listEntries(session, year: year, month: month);
    final buf = StringBuffer('occurredAt,kind,categoryId,amountCents,note\n');
    for (final e in entries) {
      final safeNote = e.note.replaceAll('"', '""');
      buf.writeln(
        '${e.occurredAt.toIso8601String()},${e.kind},${e.categoryId},${e.amountCents},"$safeNote"',
      );
    }
    return buf.toString();
  }
}
