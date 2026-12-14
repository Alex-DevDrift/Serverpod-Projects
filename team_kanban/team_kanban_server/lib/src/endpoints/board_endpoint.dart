import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class BoardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static String _channel(int boardId) => 'board_$boardId';

  static String _randomInviteCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random.secure();
    return List.generate(8, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  static Future<BoardMember> requireMember(
    Session session,
    int boardId,
    String userId,
  ) async {
    final member = await BoardMember.db.findFirstRow(
      session,
      where: (t) => t.boardId.equals(boardId) & t.userId.equals(userId),
    );
    if (member == null) {
      throw Exception('Board membership required.');
    }
    return member;
  }

  static Future<BoardSnapshot> buildAndBroadcastSnapshot(
    Session session,
    int boardId, {
    bool broadcast = true,
  }) async {
    final board = await Board.db.findById(session, boardId);
    if (board == null) throw Exception('Board not found.');
    final columns = await BoardColumn.db.find(
      session,
      where: (t) => t.boardId.equals(boardId),
      orderBy: (t) => t.sortOrder,
    );
    final cards = await BoardCard.db.find(
      session,
      where: (t) => t.boardId.equals(boardId),
      orderBy: (t) => t.sortOrder,
    );
    final members = await BoardMember.db.find(
      session,
      where: (t) => t.boardId.equals(boardId),
      orderBy: (t) => t.joinedAt,
    );
    final snap = BoardSnapshot(
      board: board,
      columns: columns,
      cards: cards,
      members: members,
    );
    if (broadcast) {
      session.messages.postMessage(_channel(boardId), snap);
    }
    return snap;
  }

  Future<Board> createBoard(
    Session session,
    String name,
    String description,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 100) {
      throw Exception('Board name must be between 1 and 100 characters.');
    }

    return session.db.transaction((transaction) async {
      final now = DateTime.now().toUtc();
      final board = await Board.db.insertRow(
        session,
        Board(
          name: cleanName,
          description: description.trim(),
          inviteCode: _randomInviteCode(),
          ownerId: userId,
          createdAt: now,
        ),
        transaction: transaction,
      );
      await BoardMember.db.insertRow(
        session,
        BoardMember(
          boardId: board.id!,
          userId: userId,
          role: 'admin',
          joinedAt: now,
        ),
        transaction: transaction,
      );
      final defaults = ['To Do', 'Doing', 'Done'];
      for (var i = 0; i < defaults.length; i++) {
        await BoardColumn.db.insertRow(
          session,
          BoardColumn(
            boardId: board.id!,
            title: defaults[i],
            sortOrder: i,
          ),
          transaction: transaction,
        );
      }
      return board;
    });
  }

  Future<Board> joinByInviteCode(Session session, String inviteCode) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final code = inviteCode.trim().toUpperCase();
    final board = await Board.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(code),
    );
    if (board == null) throw Exception('Invalid invite code.');

    final existing = await BoardMember.db.findFirstRow(
      session,
      where: (t) => t.boardId.equals(board.id!) & t.userId.equals(userId),
    );
    if (existing == null) {
      await BoardMember.db.insertRow(
        session,
        BoardMember(
          boardId: board.id!,
          userId: userId,
          role: 'member',
          joinedAt: DateTime.now().toUtc(),
        ),
      );
      await buildAndBroadcastSnapshot(session, board.id!);
    }
    return board;
  }

  Future<List<Board>> myBoards(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final memberships = await BoardMember.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (memberships.isEmpty) return [];
    final ids = memberships.map((m) => m.boardId).toSet();
    return Board.db.find(
      session,
      where: (t) => t.id.inSet(ids),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<BoardColumn> addColumn(
    Session session,
    int boardId,
    String title,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    await requireMember(session, boardId, userId);
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) throw Exception('Column title cannot be empty.');
    final existing = await BoardColumn.db.find(
      session,
      where: (t) => t.boardId.equals(boardId),
    );
    final col = await BoardColumn.db.insertRow(
      session,
      BoardColumn(
        boardId: boardId,
        title: cleanTitle,
        sortOrder: existing.length,
      ),
    );
    await buildAndBroadcastSnapshot(session, boardId);
    return col;
  }

  Future<BoardSnapshot> getSnapshot(Session session, int boardId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    await requireMember(session, boardId, userId);
    return buildAndBroadcastSnapshot(session, boardId, broadcast: false);
  }

  Stream<BoardSnapshot> streamBoard(Session session, int boardId) async* {
    final userId = ProfileEndpoint.requireUserId(session);
    await requireMember(session, boardId, userId);
    yield await buildAndBroadcastSnapshot(session, boardId, broadcast: false);
    yield* session.messages.createStream<BoardSnapshot>(_channel(boardId));
  }
}
