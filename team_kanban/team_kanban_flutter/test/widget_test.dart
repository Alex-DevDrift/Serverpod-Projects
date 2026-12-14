import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:team_kanban/screens/kanban_home_screen.dart';
import 'package:team_kanban/services/kanban_repository.dart';
import 'package:team_kanban/theme/app_theme.dart';
import 'package:team_kanban_client/team_kanban_client.dart';

class FakeKanbanRepository implements KanbanRepository {
  final _board = Board(
    id: 1,
    name: 'Sprint 1',
    description: '',
    inviteCode: 'KANBAN1',
    ownerId: 'u1',
    createdAt: DateTime.utc(2026, 1, 1),
  );
  final _cols = [
    BoardColumn(id: 1, boardId: 1, title: 'To Do', sortOrder: 0),
    BoardColumn(id: 2, boardId: 1, title: 'Doing', sortOrder: 1),
  ];
  final List<BoardCard> _cards = [
    BoardCard(
      id: 1,
      boardId: 1,
      columnId: 1,
      title: 'Initial Task',
      description: '',
      sortOrder: 0,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    ),
  ];
  final _ctrl = StreamController<BoardSnapshot>.broadcast();

  BoardSnapshot _snap() => BoardSnapshot(
        board: _board,
        columns: _cols,
        cards: List.from(_cards),
        members: [],
      );

  @override
  Future<void> signOut() async {}
  @override
  Future<List<Board>> myBoards() async => [_board];
  @override
  Future<Board> createBoard(String name, String description) async => _board;
  @override
  Future<Board> joinByInviteCode(String code) async => _board;
  @override
  Future<BoardSnapshot> getSnapshot(int boardId) async => _snap();
  @override
  Stream<BoardSnapshot> streamBoard(int boardId) => _ctrl.stream;
  @override
  Future<BoardCard> createCard(int boardId, int columnId, String title, String description) async =>
      _cards.first;
  @override
  Future<BoardCard> moveCard(int cardId, int targetColumnId, int targetOrder) async {
    _cards.first.columnId = targetColumnId;
    _ctrl.add(_snap());
    return _cards.first;
  }

  @override
  Future<List<CardComment>> listComments(int cardId) async => [];
  @override
  Future<CardComment> addComment(int cardId, String body) async =>
      throw UnimplementedError();
}

void main() {
  testWidgets('Open board and move card between columns', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: KanbanHomeScreen(repository: FakeKanbanRepository()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sprint 1'));
    await tester.pumpAndSettle();

    expect(find.text('Initial Task'), findsOneWidget);
    await tester.tap(find.text('Move to Doing'));
    await tester.pumpAndSettle();

    expect(find.text('Move to Doing'), findsNothing);
  });
}
