import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class StudyEndpoint extends Endpoint {
  Future<List<FlashCard>> listDueCards(Session session, int deckId) async {
    final userId = requireAuthUserId(session);
    final deck = await Deck.db.findById(session, deckId);
    if (deck == null || deck.ownerId != userId) {
      throw Exception('Deck not found.');
    }
    final now = DateTime.now().toUtc();
    return FlashCard.db.find(
      session,
      where: (t) =>
          t.deckId.equals(deckId) &
          t.ownerId.equals(userId) &
          t.dueAt.lessOrEquals(now),
      orderByList: (t) => [t.dueAt.asc()],
    );
  }

  Future<FlashCard> gradeCard(
    Session session, {
    required int cardId,
    required String grade,
  }) async {
    final userId = requireAuthUserId(session);
    final card = await FlashCard.db.findById(session, cardId);
    if (card == null || card.ownerId != userId) {
      throw Exception('Card not found.');
    }

    final g = grade.trim().toLowerCase();
    final now = DateTime.now().toUtc();
    late final int nextDays;
    late final DateTime nextDue;

    switch (g) {
      case 'again':
        nextDays = 0;
        nextDue = now.add(const Duration(minutes: 10));
      case 'hard':
        nextDays = card.intervalDays < 1 ? 1 : card.intervalDays + 1;
        nextDue = now.add(Duration(days: nextDays));
      case 'good':
        nextDays = card.intervalDays < 1 ? 2 : card.intervalDays * 2;
        nextDue = now.add(Duration(days: nextDays));
      case 'easy':
        nextDays = card.intervalDays < 1 ? 4 : card.intervalDays * 3;
        nextDue = now.add(Duration(days: nextDays));
      default:
        throw ArgumentError('Grade must be again, hard, good, or easy.');
    }

    return session.db.transaction((transaction) async {
      await Review.db.insertRow(
        session,
        Review(
          cardId: cardId,
          ownerId: userId,
          grade: g,
          nextIntervalDays: nextDays,
          reviewedAt: now,
        ),
        transaction: transaction,
      );
      return FlashCard.db.updateRow(
        session,
        card.copyWith(intervalDays: nextDays, dueAt: nextDue),
        transaction: transaction,
      );
    });
  }
}
