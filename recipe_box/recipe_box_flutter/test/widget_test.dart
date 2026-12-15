import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_box/screens/recipe_home_screen.dart';
import 'package:recipe_box/services/recipe_repository.dart';
import 'package:recipe_box/theme/app_theme.dart';
import 'package:recipe_box_client/recipe_box_client.dart';

class _FakeRecipeRepository implements RecipeRepository {
  final List<Recipe> _recipes = [];
  final Map<int, List<Ingredient>> _ings = {};
  final List<MealPlanEntry> _plan = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<Recipe> createRecipe({
    required String title,
    required String category,
    required String steps,
    required List<Ingredient> ingredients,
  }) async {
    final id = _recipes.length + 1;
    final r = Recipe(
      id: id,
      ownerId: _userId,
      title: title,
      category: category,
      steps: steps,
      isFavourite: false,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );
    _recipes.add(r);
    _ings[id] = ingredients;
    return r;
  }

  @override
  Future<List<Recipe>> listRecipes({
    String? query,
    String? category,
    bool favouritesOnly = false,
  }) async =>
      List.of(_recipes);

  @override
  Future<Recipe> toggleFavourite(int recipeId) async =>
      _recipes.firstWhere((r) => r.id == recipeId);

  @override
  Future<bool> deleteRecipe(int recipeId) async {
    _recipes.removeWhere((r) => r.id == recipeId);
    return true;
  }

  @override
  Future<MealPlanEntry> addMealPlanEntry({
    required int recipeId,
    required int dayOfWeek,
    required String mealSlot,
  }) async {
    final e = MealPlanEntry(
      id: _plan.length + 1,
      ownerId: _userId,
      recipeId: recipeId,
      dayOfWeek: dayOfWeek,
      mealSlot: mealSlot,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _plan.add(e);
    return e;
  }

  @override
  Future<List<ShoppingListItem>> generateShoppingList() async {
    final items = <ShoppingListItem>[];
    for (final p in _plan) {
      for (final i in (_ings[p.recipeId] ?? const <Ingredient>[])) {
        items.add(
          ShoppingListItem(
            name: i.name,
            unit: i.unit,
            totalQuantity: i.quantity,
          ),
        );
      }
    }
    return items;
  }
}

void main() {
  testWidgets('Add recipe and add to meal plan shopping list', (tester) async {
    final repo = _FakeRecipeRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: RecipeHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add Recipe'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Recipe title'),
      'Tomato Pasta',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Main ingredient'),
      'Tomato',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Steps'),
      'Boil pasta and mix.',
    );
    await tester.tap(find.text('Save Recipe'));
    await tester.pumpAndSettle();

    expect(find.text('Tomato Pasta'), findsOneWidget);
    await tester.tap(find.text('Add to Plan'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Shopping List'));
    await tester.pumpAndSettle();
    expect(find.text('Tomato'), findsOneWidget);
  });
}
