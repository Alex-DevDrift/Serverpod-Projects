import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class RecipeEndpoint extends Endpoint {
  static const int maxPhotoBytes = 2 * 1024 * 1024;
  static const Set<String> allowedMimes = {'image/jpeg', 'image/png', 'image/webp'};

  Future<Recipe> createRecipe(
    Session session, {
    required String title,
    required String category,
    required String steps,
    required List<Ingredient> ingredients,
    ByteData? photoBytes,
    String? photoMimeType,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 120) {
      throw ArgumentError('Title must be 1 to 120 characters.');
    }
    if (steps.trim().isEmpty) {
      throw ArgumentError('Steps cannot be empty.');
    }

    String? encodedPhoto;
    String? validMime;
    if (photoBytes != null) {
      if (photoBytes.lengthInBytes == 0 ||
          photoBytes.lengthInBytes > maxPhotoBytes) {
        throw ArgumentError('Photo must be between 1 byte and 2 MB.');
      }
      final mime = photoMimeType?.trim().toLowerCase() ?? '';
      if (!allowedMimes.contains(mime)) {
        throw ArgumentError('Photo must be image/jpeg, image/png, or image/webp.');
      }
      final bytes = photoBytes.buffer.asUint8List(
        photoBytes.offsetInBytes,
        photoBytes.lengthInBytes,
      );
      encodedPhoto = base64Encode(bytes);
      validMime = mime;
    }

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final recipe = await Recipe.db.insertRow(
        session,
        Recipe(
          ownerId: userId,
          title: cleanTitle,
          category: category.trim().isEmpty ? 'Other' : category.trim(),
          steps: steps.trim(),
          isFavourite: false,
          photoMimeType: validMime,
          photoBytesBase64: encodedPhoto,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      for (final ing in ingredients) {
        if (ing.name.trim().isEmpty || ing.quantity <= 0) {
          throw ArgumentError('Ingredient name and positive quantity required.');
        }
        await Ingredient.db.insertRow(
          session,
          Ingredient(
            recipeId: recipe.id!,
            ownerId: userId,
            name: ing.name.trim(),
            quantity: ing.quantity,
            unit: ing.unit.trim().toLowerCase(),
          ),
          transaction: transaction,
        );
      }
      return recipe;
    });
  }

  Future<List<Recipe>> listRecipes(
    Session session, {
    String? query,
    String? category,
    bool favouritesOnly = false,
  }) async {
    final userId = requireAuthUserId(session);
    final rows = await Recipe.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.isFavourite.desc(), t.updatedAt.desc()],
    );
    final q = query?.trim().toLowerCase() ?? '';
    final cat = category?.trim().toLowerCase() ?? '';
    return rows.where((r) {
      if (favouritesOnly && !r.isFavourite) return false;
      if (cat.isNotEmpty && r.category.toLowerCase() != cat) return false;
      if (q.isNotEmpty &&
          !r.title.toLowerCase().contains(q) &&
          !r.steps.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<List<Ingredient>> listIngredients(
    Session session,
    int recipeId,
  ) async {
    final userId = requireAuthUserId(session);
    final recipe = await Recipe.db.findById(session, recipeId);
    if (recipe == null || recipe.ownerId != userId) {
      throw Exception('Recipe not found.');
    }
    return Ingredient.db.find(
      session,
      where: (t) => t.recipeId.equals(recipeId) & t.ownerId.equals(userId),
    );
  }

  Future<Recipe> toggleFavourite(Session session, int recipeId) async {
    final userId = requireAuthUserId(session);
    final recipe = await Recipe.db.findById(session, recipeId);
    if (recipe == null || recipe.ownerId != userId) {
      throw Exception('Recipe not found.');
    }
    return Recipe.db.updateRow(
      session,
      recipe.copyWith(
        isFavourite: !recipe.isFavourite,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<bool> deleteRecipe(Session session, int recipeId) async {
    final userId = requireAuthUserId(session);
    final recipe = await Recipe.db.findById(session, recipeId);
    if (recipe == null || recipe.ownerId != userId) {
      throw Exception('Recipe not found.');
    }
    await Recipe.db.deleteRow(session, recipe);
    return true;
  }
}
