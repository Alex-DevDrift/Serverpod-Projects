import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class DeckEndpoint extends Endpoint {
  static String _randomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rng = Random.secure();
    return List.generate(6, (_) => chars[rng.nextInt(chars.length)]).join();
  }

  Future<Deck> createDeck(Session session, String title) async {
    final userId = requireAuthUserId(session);
    final clean = title.trim();
    if (clean.isEmpty) throw ArgumentError('Deck title required.');
    return Deck.db.insertRow(
      session,
      Deck(
        ownerId: userId,
        title: clean,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Deck>> listDecks(Session session) async {
    final userId = requireAuthUserId(session);
    return Deck.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<FlashCard> addCard(
    Session session, {
    required int deckId,
    required String front,
    required String back,
  }) async {
    final userId = requireAuthUserId(session);
    final deck = await Deck.db.findById(session, deckId);
    if (deck == null || deck.ownerId != userId) {
      throw Exception('Deck not found.');
    }
    final now = DateTime.now().toUtc();
    return FlashCard.db.insertRow(
      session,
      FlashCard(
        deckId: deckId,
        ownerId: userId,
        front: front.trim(),
        back: back.trim(),
        intervalDays: 0,
        dueAt: now,
        createdAt: now,
      ),
    );
  }

  Future<String> shareDeck(Session session, int deckId) async {
    final userId = requireAuthUserId(session);
    final deck = await Deck.db.findById(session, deckId);
    if (deck == null || deck.ownerId != userId) {
      throw Exception('Deck not found.');
    }
    final code = deck.shareCode ?? _randomCode();
    await Deck.db.updateRow(session, deck.copyWith(shareCode: code));
    return code;
  }

  Future<Deck> importDeckByCode(Session session, String shareCode) async {
    final userId = requireAuthUserId(session);
    final source = await Deck.db.findFirstRow(
      session,
      where: (t) => t.shareCode.equals(shareCode.trim().toUpperCase()),
    );
    if (source == null) throw Exception('Shared deck not found.');

    final sourceCards = await FlashCard.db.find(
      session,
      where: (t) => t.deckId.equals(source.id!),
    );
    final now = DateTime.now().toUtc();

    return session.db.transaction((transaction) async {
      final copy = await Deck.db.insertRow(
        session,
        Deck(
          ownerId: userId,
          title: '${source.title} (Copy)',
          createdAt: now,
        ),
        transaction: transaction,
      );
      for (final c in sourceCards) {
        await FlashCard.db.insertRow(
          session,
          FlashCard(
            deckId: copy.id!,
            ownerId: userId,
            front: c.front,
            back: c.back,
            intervalDays: 0,
            dueAt: now,
            createdAt: now,
          ),
          transaction: transaction,
        );
      }
      return copy;
    });
  }
}
