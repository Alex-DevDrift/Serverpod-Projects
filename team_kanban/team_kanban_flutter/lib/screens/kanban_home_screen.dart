import 'dart:async';

import 'package:flutter/material.dart';
import 'package:team_kanban_client/team_kanban_client.dart';

import '../services/kanban_repository.dart';
import '../theme/app_theme.dart';

class KanbanHomeScreen extends StatefulWidget {
  final KanbanRepository repository;
  const KanbanHomeScreen({super.key, required this.repository});

  @override
  State<KanbanHomeScreen> createState() => _KanbanHomeScreenState();
}

class _KanbanHomeScreenState extends State<KanbanHomeScreen> {
  List<Board> _boards = [];
  bool _loading = true;
  final _inviteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _inviteCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final boards = await widget.repository.myBoards();
      if (mounted) {
        setState(() {
          _boards = boards;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _createBoardDialog() async {
    final nameCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text('Create Board'),
        content: TextField(
          controller: nameCtrl,
          decoration: const InputDecoration(labelText: 'Board Name'),
        ),
        actions: [
          OutlinedButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              await widget.repository.createBoard(nameCtrl.text, '');
              if (ctx.mounted) Navigator.pop(ctx);
              await _load();
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Boards'),
        actions: [
          IconButton(tooltip: 'Refresh', onPressed: _load, icon: const Icon(Icons.refresh)),
          IconButton(
            tooltip: 'Sign out',
            onPressed: widget.repository.signOut,
            icon: const Icon(Icons.logout, color: AppColors.danger),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _inviteCtrl,
                                    decoration: const InputDecoration(labelText: 'Board Invite Code'),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () async {
                                    await widget.repository.joinByInviteCode(_inviteCtrl.text);
                                    _inviteCtrl.clear();
                                    await _load();
                                  },
                                  child: const Text('Join'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: _createBoardDialog,
                              icon: const Icon(Icons.add),
                              label: const Text('Create New Board'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_boards.isEmpty)
                      const Center(
                        child: Text('No boards yet.', style: TextStyle(color: AppColors.greyText)),
                      )
                    else
                      ..._boards.map((b) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Card(
                              child: ListTile(
                                title: Text(b.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                                subtitle: Text('Invite Code: ${b.inviteCode}'),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => BoardViewScreen(
                                      repository: widget.repository,
                                      board: b,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )),
                  ],
                ),
              ),
            ),
    );
  }
}

class BoardViewScreen extends StatefulWidget {
  final KanbanRepository repository;
  final Board board;
  const BoardViewScreen({super.key, required this.repository, required this.board});

  @override
  State<BoardViewScreen> createState() => _BoardViewScreenState();
}

class _BoardViewScreenState extends State<BoardViewScreen> {
  BoardSnapshot? _snapshot;
  StreamSubscription<BoardSnapshot>? _sub;

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> _init() async {
    final snap = await widget.repository.getSnapshot(widget.board.id!);
    if (mounted) setState(() => _snapshot = snap);
    _sub = widget.repository.streamBoard(widget.board.id!).listen((s) {
      if (mounted) setState(() => _snapshot = s);
    });
  }

  Future<void> _addCardDialog(BoardColumn col) async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.background,
        title: Text('Add Card to ${col.title}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title')),
            const SizedBox(height: 10),
            TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description')),
          ],
        ),
        actions: [
          OutlinedButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              if (titleCtrl.text.trim().isEmpty) return;
              await widget.repository.createCard(
                widget.board.id!,
                col.id!,
                titleCtrl.text,
                descCtrl.text,
              );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final snap = _snapshot;
    return Scaffold(
      appBar: AppBar(title: Text(widget.board.name)),
      body: snap == null
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(16),
              itemCount: snap.columns.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, colIdx) {
                final col = snap.columns[colIdx];
                final cards = snap.cards
                    .where((c) => c.columnId == col.id)
                    .toList()
                  ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
                final nextCol = colIdx + 1 < snap.columns.length
                    ? snap.columns[colIdx + 1]
                    : null;

                return SizedBox(
                  width: 280,
                  child: Card(
                    color: AppColors.surfaceLight,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(col.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              IconButton(
                                tooltip: 'Add card',
                                onPressed: () => _addCardDialog(col),
                                icon: const Icon(Icons.add, color: AppColors.accent),
                              ),
                            ],
                          ),
                          const Divider(height: 1),
                          const SizedBox(height: 8),
                          Expanded(
                            child: ListView.separated(
                              itemCount: cards.length,
                              separatorBuilder: (_, __) => const SizedBox(height: 8),
                              itemBuilder: (context, i) {
                                final card = cards[i];
                                return Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(card.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                                        if (card.description.isNotEmpty)
                                          Text(
                                            card.description,
                                            style: const TextStyle(fontSize: 13, color: AppColors.greyText),
                                          ),
                                        if (nextCol != null)
                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: TextButton(
                                              onPressed: () => widget.repository.moveCard(
                                                card.id!,
                                                nextCol.id!,
                                                0,
                                              ),
                                              child: Text('Move to ${nextCol.title}'),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
