import 'package:recipe_box_client/recipe_box_client.dart';

abstract class RecipeRepository {
  Future<List<Recipe>> listRecipes({
    String? query,
    String? category,
    bool favouritesOnly = false,
  });
  Future<Recipe> createRecipe({
    required String title,
    required String category,
    required String steps,
    required List<Ingredient> ingredients,
  });
  Future<Recipe> toggleFavourite(int recipeId);
  Future<bool> deleteRecipe(int recipeId);
  Future<MealPlanEntry> addMealPlanEntry({
    required int recipeId,
    required int dayOfWeek,
    required String mealSlot,
  });
  Future<List<ShoppingListItem>> generateShoppingList();
}

class ServerpodRecipeRepository implements RecipeRepository {
  ServerpodRecipeRepository(this.client);

  final Client client;

  @override
  Future<List<Recipe>> listRecipes({
    String? query,
    String? category,
    bool favouritesOnly = false,
  }) =>
      client.recipe.listRecipes(
        query: query,
        category: category,
        favouritesOnly: favouritesOnly,
      );

  @override
  Future<Recipe> createRecipe({
    required String title,
    required String category,
    required String steps,
    required List<Ingredient> ingredients,
  }) =>
      client.recipe.createRecipe(
        title: title,
        category: category,
        steps: steps,
        ingredients: ingredients,
      );

  @override
  Future<Recipe> toggleFavourite(int recipeId) =>
      client.recipe.toggleFavourite(recipeId);

  @override
  Future<bool> deleteRecipe(int recipeId) =>
      client.recipe.deleteRecipe(recipeId);

  @override
  Future<MealPlanEntry> addMealPlanEntry({
    required int recipeId,
    required int dayOfWeek,
    required String mealSlot,
  }) =>
      client.plan.addMealPlanEntry(
        recipeId: recipeId,
        dayOfWeek: dayOfWeek,
        mealSlot: mealSlot,
      );

  @override
  Future<List<ShoppingListItem>> generateShoppingList() =>
      client.plan.generateShoppingList();
}
