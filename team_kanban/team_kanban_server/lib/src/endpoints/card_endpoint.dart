import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'board_endpoint.dart';
import 'profile_endpoint.dart';

class CardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<BoardCard> createCard(
    Session session,
    int boardId,
    int columnId,
    String title,
    String description, {
    String? assigneeId,
    DateTime? dueDate,
  }) async {
    final userId = ProfileEndpoint.requireUserId(session);
    await BoardEndpoint.requireMember(session, boardId, userId);

    final col = await BoardColumn.db.findById(session, columnId);
    if (col == null || col.boardId != boardId) {
      throw Exception('Invalid column.');
    }
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 140) {
      throw Exception('Card title must be between 1 and 140 characters.');
    }

    final existing = await BoardCard.db.find(
      session,
      where: (t) => t.columnId.equals(columnId),
    );
    final now = DateTime.now().toUtc();
    final card = await BoardCard.db.insertRow(
      session,
      BoardCard(
        boardId: boardId,
        columnId: columnId,
        title: cleanTitle,
        description: description.trim(),
        assigneeId: assigneeId,
        dueDate: dueDate?.toUtc(),
        sortOrder: existing.length,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await BoardEndpoint.buildAndBroadcastSnapshot(session, boardId);
    return card;
  }

  Future<BoardCard> moveCard(
    Session session,
    int cardId,
    int targetColumnId,
    int targetOrder,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final card = await BoardCard.db.findById(session, cardId);
    if (card == null) throw Exception('Card not found.');
    await BoardEndpoint.requireMember(session, card.boardId, userId);

    final targetCol = await BoardColumn.db.findById(session, targetColumnId);
    if (targetCol == null || targetCol.boardId != card.boardId) {
      throw Exception('Invalid target column.');
    }

    await session.db.transaction((transaction) async {
      final targetCards = await BoardCard.db.find(
        session,
        where: (t) => t.columnId.equals(targetColumnId),
        orderBy: (t) => t.sortOrder,
        transaction: transaction,
      );
      targetCards.removeWhere((c) => c.id == card.id);
      final clampedIndex = targetOrder.clamp(0, targetCards.length);
      card.columnId = targetColumnId;
      card.updatedAt = DateTime.now().toUtc();
      targetCards.insert(clampedIndex, card);

      for (var i = 0; i < targetCards.length; i++) {
        targetCards[i].sortOrder = i;
        await BoardCard.db.updateRow(
          session,
          targetCards[i],
          transaction: transaction,
        );
      }
    });

    await BoardEndpoint.buildAndBroadcastSnapshot(session, card.boardId);
    return card;
  }

  Future<CardComment> addComment(
    Session session,
    int cardId,
    String body,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final card = await BoardCard.db.findById(session, cardId);
    if (card == null) throw Exception('Card not found.');
    await BoardEndpoint.requireMember(session, card.boardId, userId);
    final cleanBody = body.trim();
    if (cleanBody.isEmpty) throw Exception('Comment cannot be empty.');

    return CardComment.db.insertRow(
      session,
      CardComment(
        cardId: cardId,
        authorId: userId,
        body: cleanBody,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<CardComment>> listComments(Session session, int cardId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final card = await BoardCard.db.findById(session, cardId);
    if (card == null) throw Exception('Card not found.');
    await BoardEndpoint.requireMember(session, card.boardId, userId);
    return CardComment.db.find(
      session,
      where: (t) => t.cardId.equals(cardId),
      orderBy: (t) => t.createdAt,
    );
  }
}
