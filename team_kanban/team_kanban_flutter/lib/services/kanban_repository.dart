import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;
import 'package:team_kanban_client/team_kanban_client.dart';

abstract class KanbanRepository {
  Future<void> signOut();
  Future<List<Board>> myBoards();
  Future<Board> createBoard(String name, String description);
  Future<Board> joinByInviteCode(String code);
  Future<BoardSnapshot> getSnapshot(int boardId);
  Stream<BoardSnapshot> streamBoard(int boardId);
  Future<BoardCard> createCard(int boardId, int columnId, String title, String description);
  Future<BoardCard> moveCard(int cardId, int targetColumnId, int targetOrder);
  Future<List<CardComment>> listComments(int cardId);
  Future<CardComment> addComment(int cardId, String body);
}

class ServerpodKanbanRepository implements KanbanRepository {
  final Client client;
  ServerpodKanbanRepository(this.client);

  @override
  Future<void> signOut() => client.auth.signOutDevice();
  @override
  Future<List<Board>> myBoards() => client.board.myBoards();
  @override
  Future<Board> createBoard(String name, String description) =>
      client.board.createBoard(name, description);
  @override
  Future<Board> joinByInviteCode(String code) =>
      client.board.joinByInviteCode(code);
  @override
  Future<BoardSnapshot> getSnapshot(int boardId) =>
      client.board.getSnapshot(boardId);
  @override
  Stream<BoardSnapshot> streamBoard(int boardId) =>
      client.board.streamBoard(boardId);
  @override
  Future<BoardCard> createCard(int boardId, int columnId, String title, String description) =>
      client.card.createCard(boardId, columnId, title, description);
  @override
  Future<BoardCard> moveCard(int cardId, int targetColumnId, int targetOrder) =>
      client.card.moveCard(cardId, targetColumnId, targetOrder);
  @override
  Future<List<CardComment>> listComments(int cardId) =>
      client.card.listComments(cardId);
  @override
  Future<CardComment> addComment(int cardId, String body) =>
      client.card.addComment(cardId, body);
}
