import 'package:flutter/material.dart';
import 'package:quiz_battle_client/quiz_battle_client.dart';

import '../services/game_repository.dart';
import '../theme/app_theme.dart';

class QuizHomeScreen extends StatefulWidget {
  const QuizHomeScreen({super.key, required this.repository});

  final GameRepository repository;

  @override
  State<QuizHomeScreen> createState() => _QuizHomeScreenState();
}

class _QuizHomeScreenState extends State<QuizHomeScreen> {
  final _roomTitleController = TextEditingController();
  final _joinCodeController = TextEditingController();
  final _nicknameController = TextEditingController();

  Room? _room;
  String? _hostToken;
  String? _playerToken;
  List<Score> _scores = const [];
  String? _statusMessage;

  @override
  void dispose() {
    _roomTitleController.dispose();
    _joinCodeController.dispose();
    _nicknameController.dispose();
    super.dispose();
  }

  Future<void> _createRoom() async {
    final title = _roomTitleController.text.trim();
    if (title.isEmpty) return;
    final res = await widget.repository.createRoom(title);
    final board = await widget.repository.leaderboard(res.room.code);
    if (!mounted) return;
    setState(() {
      _room = res.room;
      _hostToken = res.hostToken;
      _scores = board;
      _statusMessage = 'Room ${res.room.code} created.';
    });
  }

  Future<void> _joinRoom() async {
    final code = _joinCodeController.text.trim().toUpperCase();
    final nick = _nicknameController.text.trim();
    if (code.isEmpty || nick.isEmpty) return;
    final res = await widget.repository.joinRoom(
      roomCode: code,
      nickname: nick,
    );
    final board = await widget.repository.leaderboard(res.room.code);
    if (!mounted) return;
    setState(() {
      _room = res.room;
      _playerToken = res.playerToken;
      _scores = board;
      _statusMessage = 'Joined room ${res.room.code} as $nick.';
    });
  }

  Future<void> _refreshBoard() async {
    if (_room == null) return;
    final board = await widget.repository.leaderboard(_room!.code);
    if (!mounted) return;
    setState(() => _scores = board);
  }

  Future<void> _endGame() async {
    if (_room == null || _hostToken == null) return;
    final updated = await widget.repository.endGame(
      roomCode: _room!.code,
      hostToken: _hostToken!,
    );
    final board = await widget.repository.leaderboard(updated.code);
    if (!mounted) return;
    setState(() {
      _room = updated;
      _scores = board;
      _statusMessage = 'Quiz ended. Final leaderboard frozen.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Battle'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          if (_room != null)
            IconButton(
              tooltip: 'Refresh leaderboard',
              onPressed: _refreshBoard,
              icon: const Icon(Icons.refresh),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (_statusMessage != null) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      _statusMessage!,
                      style: const TextStyle(color: AppTheme.accent),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              if (_room == null) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Host a Quiz Room',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _roomTitleController,
                          decoration: const InputDecoration(
                            labelText: 'Quiz title',
                          ),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: _createRoom,
                          child: const Text('Create Room'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Join with Room Code',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _joinCodeController,
                          decoration: const InputDecoration(
                            labelText: 'Room code',
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _nicknameController,
                          decoration: const InputDecoration(
                            labelText: 'Nickname',
                          ),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: _joinRoom,
                          child: const Text('Join Room'),
                        ),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_room!.title} (${_room!.code})',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Status: ${_room!.status.toUpperCase()}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_hostToken != null && _room!.status != 'ended')
                          OutlinedButton(
                            onPressed: _endGame,
                            child: const Text('End Quiz'),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Leaderboard',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                if (_scores.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'Waiting for players to join.',
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                    ),
                  )
                else
                  ..._scores.asMap().entries.map(
                        (entry) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Card(
                            child: ListTile(
                              leading: Text('#${entry.key + 1}'),
                              title: Text(entry.value.nickname),
                              trailing: Text(
                                '${entry.value.totalPoints} pts',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.accent,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                if (_playerToken != null && _room!.status == 'ended')
                  const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      'Final results are locked.',
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
