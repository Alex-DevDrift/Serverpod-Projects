import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class SnippetEndpoint extends Endpoint {
  static String _randomToken() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final rng = Random.secure();
    return List.generate(24, (_) => chars[rng.nextInt(chars.length)]).join();
  }

  Future<Snippet> createSnippet(
    Session session, {
    required String title,
    required String language,
    required String code,
    required List<String> tags,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || code.trim().isEmpty) {
      throw ArgumentError('Title and code are required.');
    }
    final cleanTags = tags
        .map((t) => t.trim().toLowerCase())
        .where((t) => t.isNotEmpty)
        .toSet()
        .toList();

    for (final tagName in cleanTags) {
      final exists = await Tag.db.findFirstRow(
        session,
        where: (t) => t.ownerId.equals(userId) & t.name.equals(tagName),
      );
      if (exists == null) {
        await Tag.db.insertRow(session, Tag(ownerId: userId, name: tagName));
      }
    }

    final now = DateTime.now().toUtc();
    return Snippet.db.insertRow(
      session,
      Snippet(
        ownerId: userId,
        title: cleanTitle,
        language: language.trim().isEmpty ? 'dart' : language.trim().toLowerCase(),
        code: code,
        tagsCsv: cleanTags.join(','),
        isFavourite: false,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<Snippet> updateSnippet(
    Session session, {
    required int snippetId,
    required String title,
    required String code,
  }) async {
    final userId = requireAuthUserId(session);
    final row = await Snippet.db.findById(session, snippetId);
    if (row == null || row.ownerId != userId) {
      throw Exception('Snippet not found.');
    }
    return Snippet.db.updateRow(
      session,
      row.copyWith(
        title: title.trim(),
        code: code,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Snippet>> listSnippets(
    Session session, {
    String? query,
    bool favouritesOnly = false,
  }) async {
    final userId = requireAuthUserId(session);
    final all = await Snippet.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.isFavourite.desc(), t.updatedAt.desc()],
    );
    final q = query?.trim().toLowerCase() ?? '';
    return all.where((s) {
      if (favouritesOnly && !s.isFavourite) return false;
      if (q.isNotEmpty &&
          !s.title.toLowerCase().contains(q) &&
          !s.tagsCsv.toLowerCase().contains(q) &&
          !s.code.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<Snippet> toggleFavourite(Session session, int snippetId) async {
    final userId = requireAuthUserId(session);
    final row = await Snippet.db.findById(session, snippetId);
    if (row == null || row.ownerId != userId) {
      throw Exception('Snippet not found.');
    }
    return Snippet.db.updateRow(
      session,
      row.copyWith(isFavourite: !row.isFavourite),
    );
  }

  Future<String> shareSnippet(Session session, int snippetId) async {
    final userId = requireAuthUserId(session);
    final row = await Snippet.db.findById(session, snippetId);
    if (row == null || row.ownerId != userId) {
      throw Exception('Snippet not found.');
    }
    final token = row.shareToken ?? _randomToken();
    await Snippet.db.updateRow(session, row.copyWith(shareToken: token));
    return token;
  }

  Future<bool> unshareSnippet(Session session, int snippetId) async {
    final userId = requireAuthUserId(session);
    final row = await Snippet.db.findById(session, snippetId);
    if (row == null || row.ownerId != userId) {
      throw Exception('Snippet not found.');
    }
    await Snippet.db.updateRow(session, row.copyWith(shareToken: null));
    return true;
  }

  Future<Snippet?> getSharedSnippet(Session session, String token) async {
    final clean = token.trim();
    if (clean.isEmpty) return null;
    return Snippet.db.findFirstRow(
      session,
      where: (t) => t.shareToken.equals(clean),
    );
  }
}
