import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class PlanEndpoint extends Endpoint {
  Future<MealPlanEntry> addMealPlanEntry(
    Session session, {
    required int recipeId,
    required int dayOfWeek,
    required String mealSlot,
  }) async {
    final userId = requireAuthUserId(session);
    final recipe = await Recipe.db.findById(session, recipeId);
    if (recipe == null || recipe.ownerId != userId) {
      throw Exception('Recipe not found.');
    }
    if (dayOfWeek < 1 || dayOfWeek > 7) {
      throw ArgumentError('dayOfWeek must be 1..7.');
    }
    return MealPlanEntry.db.insertRow(
      session,
      MealPlanEntry(
        ownerId: userId,
        recipeId: recipeId,
        dayOfWeek: dayOfWeek,
        mealSlot: mealSlot.trim().isEmpty ? 'Dinner' : mealSlot.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<MealPlanEntry>> listWeekPlan(Session session) async {
    final userId = requireAuthUserId(session);
    return MealPlanEntry.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.dayOfWeek.asc(), t.createdAt.asc()],
    );
  }

  Future<List<ShoppingListItem>> generateShoppingList(Session session) async {
    final userId = requireAuthUserId(session);
    final entries = await MealPlanEntry.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
    );
    if (entries.isEmpty) return const [];

    final merged = <String, ShoppingListItem>{};
    for (final entry in entries) {
      final ings = await Ingredient.db.find(
        session,
        where: (t) =>
            t.recipeId.equals(entry.recipeId) & t.ownerId.equals(userId),
      );
      for (final ing in ings) {
        final key = '${ing.name.toLowerCase()}::${ing.unit.toLowerCase()}';
        final existing = merged[key];
        if (existing == null) {
          merged[key] = ShoppingListItem(
            name: ing.name,
            unit: ing.unit,
            totalQuantity: ing.quantity,
          );
        } else {
          merged[key] = ShoppingListItem(
            name: existing.name,
            unit: existing.unit,
            totalQuantity: existing.totalQuantity + ing.quantity,
          );
        }
      }
    }

    final result = merged.values.toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return result;
  }
}
