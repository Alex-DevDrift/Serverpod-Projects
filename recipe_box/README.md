# recipe_box

A personal recipe collection with ingredients, photos, weekly meal planning, and auto-merged shopping lists built with Flutter and Serverpod (free, local-only setup).

## Idea
Store personal recipes with ingredients and optional validated photos, schedule recipes onto a weekly meal plan, and merge duplicate ingredients automatically into a single shopping list.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Recipe CRUD with category, steps, ingredients, and favourites
- Server-validated image upload (`image/jpeg`, `image/png`, `image/webp`, max 2 MB)
- Weekly meal planner (`PlanEndpoint`)
- Duplicate-merging shopping list generator (aggregates by ingredient name + unit)
- Strict per-user `ownerId` isolation

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Recipes (`RecipeHomeScreen` - Recipes tab)**: Search, favourite toggle, and one-tap Add to Plan.
- **Add Recipe (`RecipeHomeScreen` - Add Recipe tab)**: Create recipe with ingredient quantities and steps.
- **Shopping List (`RecipeHomeScreen` - Shopping List tab)**: Aggregated quantities from planned meals.

## Models
- `Recipe` (`ownerId`, `title`, `category`, `steps`, `isFavourite`, `photoMimeType`, `photoBytesBase64`, `createdAt`, `updatedAt`)
- `Ingredient` (`recipeId`, `ownerId`, `name`, `quantity`, `unit`)
- `MealPlanEntry` (`ownerId`, `recipeId`, `dayOfWeek`, `mealSlot`, `createdAt`)
- `ShoppingListItem` (`name`, `unit`, `totalQuantity`)

## Endpoints
- `RecipeEndpoint`: `createRecipe`, `listRecipes`, `listIngredients`, `toggleFavourite`, `deleteRecipe`
- `PlanEndpoint`: `addMealPlanEntry`, `listWeekPlan`, `generateShoppingList`

## How to Run
```powershell
cd recipe_box
dart pub get
cd recipe_box_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `recipe_box_server`, `flutter test` in `recipe_box_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: unit conversion (e.g. grams to kilograms) and public recipe sharing.
