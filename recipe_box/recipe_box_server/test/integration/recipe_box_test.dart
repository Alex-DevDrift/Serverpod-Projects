import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../../lib/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given RecipeBox endpoints', (sessionBuilder, endpoints) {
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

    test('shopping list merges duplicates, owner isolation, photo validation', () async {
      // Invalid MIME type rejected.
      await expectLater(
        endpoints.recipe.createRecipe(
          sessionA,
          title: 'Bad Photo Recipe',
          category: 'Dinner',
          steps: 'Cook.',
          ingredients: const [],
          photoBytes: ByteData.sublistView(Uint8List.fromList([1, 2, 3])),
          photoMimeType: 'application/pdf',
        ),
        throwsArgumentError,
      );

      final r1 = await endpoints.recipe.createRecipe(
        sessionA,
        title: 'Tomato Pasta',
        category: 'Dinner',
        steps: 'Boil pasta and simmer tomato sauce.',
        ingredients: [
          Ingredient(
            recipeId: 0,
            ownerId: userAId,
            name: 'Tomato',
            quantity: 2,
            unit: 'pcs',
          ),
          Ingredient(
            recipeId: 0,
            ownerId: userAId,
            name: 'Pasta',
            quantity: 200,
            unit: 'g',
          ),
        ],
        photoBytes: ByteData.sublistView(Uint8List.fromList([0xFF, 0xD8, 0xFF])),
        photoMimeType: 'image/jpeg',
      );

      final r2 = await endpoints.recipe.createRecipe(
        sessionA,
        title: 'Tomato Salad',
        category: 'Lunch',
        steps: 'Chop tomatoes.',
        ingredients: [
          Ingredient(
            recipeId: 0,
            ownerId: userAId,
            name: 'tomato',
            quantity: 3,
            unit: 'pcs',
          ),
        ],
      );

      await endpoints.plan.addMealPlanEntry(
        sessionA,
        recipeId: r1.id!,
        dayOfWeek: 1,
        mealSlot: 'Dinner',
      );
      await endpoints.plan.addMealPlanEntry(
        sessionA,
        recipeId: r2.id!,
        dayOfWeek: 2,
        mealSlot: 'Lunch',
      );

      final list = await endpoints.plan.generateShoppingList(sessionA);
      final tomato = list.firstWhere((i) => i.name.toLowerCase() == 'tomato');
      expect(tomato.totalQuantity, 5);

      // User B cannot access User A's recipes or ingredients.
      expect(
        await endpoints.recipe.listRecipes(sessionB),
        isEmpty,
      );
      await expectLater(
        endpoints.recipe.deleteRecipe(sessionB, r1.id!),
        throwsException,
      );
    });
  });
}
