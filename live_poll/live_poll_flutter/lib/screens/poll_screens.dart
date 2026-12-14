import 'dart:async';

import 'package:flutter/material.dart';
import 'package:live_poll_client/live_poll_client.dart';

import '../services/poll_repository.dart';
import '../theme/app_theme.dart';

class PollHomeScreen extends StatelessWidget {
  final PollRepository repository;

  const PollHomeScreen({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Poll')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Real-Time Polls & Quizzes',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Create a poll as a host or join with a 6-character room code.',
                      style: TextStyle(fontSize: 13, color: AppColors.greyText),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CreatePollScreen(repository: repository),
                        ),
                      ),
                      icon: const Icon(Icons.add_box_outlined),
                      label: const Text('Create Poll'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => JoinPollScreen(repository: repository),
                        ),
                      ),
                      icon: const Icon(Icons.login),
                      label: const Text('Join with Code'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CreatePollScreen extends StatefulWidget {
  final PollRepository repository;
  const CreatePollScreen({super.key, required this.repository});

  @override
  State<CreatePollScreen> createState() => _CreatePollScreenState();
}

class _CreatePollScreenState extends State<CreatePollScreen> {
  final _questionCtrl = TextEditingController();
  final List<TextEditingController> _optionCtrls = [
    TextEditingController(),
    TextEditingController(),
  ];
  bool _isQuiz = false;
  int _correctIndex = 0;
  bool _creating = false;
  String? _error;

  @override
  void dispose() {
    _questionCtrl.dispose();
    for (final c in _optionCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _create() async {
    setState(() {
      _creating = true;
      _error = null;
    });
    try {
      final options = _optionCtrls.map((c) => c.text.trim()).where((s) => s.isNotEmpty).toList();
      final poll = await widget.repository.createPoll(
        question: _questionCtrl.text,
        options: options,
        isQuiz: _isQuiz,
        correctOptionIndex: _isQuiz ? _correctIndex : null,
      );
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => PollRoomScreen(
            repository: widget.repository,
            code: poll.code,
            hostSecret: poll.hostSecret,
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString().replaceFirst('Exception: ', '');
          _creating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Poll')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (_error != null) ...[
                Text(_error!, style: const TextStyle(color: AppColors.danger)),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _questionCtrl,
                decoration: const InputDecoration(labelText: 'Question'),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Quiz mode (reveal correct answer on close)'),
                value: _isQuiz,
                activeThumbColor: AppColors.accent,
                onChanged: (v) => setState(() => _isQuiz = v),
              ),
              const SizedBox(height: 8),
              ...List.generate(_optionCtrls.length, (i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      if (_isQuiz)
                        Radio<int>(
                          value: i,
                          groupValue: _correctIndex,
                          activeColor: AppColors.accent,
                          onChanged: (v) => setState(() => _correctIndex = v ?? 0),
                        ),
                      Expanded(
                        child: TextField(
                          controller: _optionCtrls[i],
                          decoration: InputDecoration(labelText: 'Option ${i + 1}'),
                        ),
                      ),
                      if (_optionCtrls.length > 2)
                        IconButton(
                          tooltip: 'Remove option',
                          onPressed: () {
                            setState(() {
                              _optionCtrls.removeAt(i).dispose();
                              if (_correctIndex >= _optionCtrls.length) {
                                _correctIndex = 0;
                              }
                            });
                          },
                          icon: const Icon(Icons.close, color: AppColors.danger),
                        ),
                    ],
                  ),
                );
              }),
              if (_optionCtrls.length < 6)
                OutlinedButton.icon(
                  onPressed: () => setState(() => _optionCtrls.add(TextEditingController())),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Option'),
                ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _creating ? null : _create,
                child: Text(_creating ? 'Creating...' : 'Launch Poll'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class JoinPollScreen extends StatefulWidget {
  final PollRepository repository;
  const JoinPollScreen({super.key, required this.repository});

  @override
  State<JoinPollScreen> createState() => _JoinPollScreenState();
}

class _JoinPollScreenState extends State<JoinPollScreen> {
  final _codeCtrl = TextEditingController();
  final _nameCtrl = TextEditingController(text: 'Participant');
  bool _joining = false;
  String? _error;

  @override
  void dispose() {
    _codeCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    setState(() {
      _joining = true;
      _error = null;
    });
    try {
      final participant = await widget.repository.joinPoll(
        _codeCtrl.text,
        _nameCtrl.text,
      );
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => PollRoomScreen(
            repository: widget.repository,
            code: _codeCtrl.text.trim().toUpperCase(),
            participantToken: participant.participantToken,
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString().replaceFirst('Exception: ', '');
          _joining = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Join with Code')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_error != null) ...[
                      Text(_error!, style: const TextStyle(color: AppColors.danger)),
                      const SizedBox(height: 10),
                    ],
                    TextField(
                      controller: _codeCtrl,
                      textCapitalization: TextCapitalization.characters,
                      decoration: const InputDecoration(labelText: 'Room Code'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _nameCtrl,
                      decoration: const InputDecoration(labelText: 'Display Name'),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _joining ? null : _join,
                      child: Text(_joining ? 'Joining...' : 'Join Room'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PollRoomScreen extends StatefulWidget {
  final PollRepository repository;
  final String code;
  final String? participantToken;
  final String? hostSecret;

  const PollRoomScreen({
    super.key,
    required this.repository,
    required this.code,
    this.participantToken,
    this.hostSecret,
  });

  @override
  State<PollRoomScreen> createState() => _PollRoomScreenState();
}

class _PollRoomScreenState extends State<PollRoomScreen> {
  PollResults? _results;
  StreamSubscription<PollResults>? _sub;
  bool _hasVoted = false;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadAndListen();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> _loadAndListen() async {
    try {
      final initial = await widget.repository.getResults(widget.code);
      if (mounted) setState(() => _results = initial);
      _sub = widget.repository.streamResults(widget.code).listen((event) {
        if (mounted) setState(() => _results = event);
      });
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  Future<void> _castVote(int optionId) async {
    if (widget.participantToken == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final updated = await widget.repository.vote(
        widget.code,
        widget.participantToken!,
        optionId,
      );
      if (mounted) {
        setState(() {
          _results = updated;
          _hasVoted = true;
          _busy = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString().replaceFirst('Exception: ', '');
          _busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isHost = widget.hostSecret != null;
    final res = _results;

    return Scaffold(
      appBar: AppBar(
        title: Text('Room ${widget.code}'),
        actions: [
          if (isHost && res?.poll.status == 'open')
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
                onPressed: _busy
                    ? null
                    : () async {
                        final closed = await widget.repository.closePoll(
                          widget.code,
                          widget.hostSecret!,
                        );
                        if (mounted) setState(() => _results = closed);
                      },
                child: const Text('Close Poll'),
              ),
            ),
        ],
      ),
      body: res == null
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    if (_error != null) ...[
                      Text(_error!, style: const TextStyle(color: AppColors.danger)),
                      const SizedBox(height: 12),
                    ],
                    Text(
                      res.poll.question,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Status: ${res.poll.status.toUpperCase()} • Total votes: ${res.totalVotes}',
                      style: const TextStyle(fontSize: 13, color: AppColors.greyText),
                    ),
                    const SizedBox(height: 16),
                    ...res.options.map((opt) {
                      final ratio = res.totalVotes == 0
                          ? 0.0
                          : opt.voteCount / res.totalVotes;
                      final isCorrect = res.poll.status == 'closed' &&
                          res.poll.correctOptionId == opt.id;
                      final canVote = !isHost &&
                          !_hasVoted &&
                          res.poll.status == 'open' &&
                          !_busy;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(
                              color: isCorrect ? AppColors.accent : AppColors.border,
                              width: isCorrect ? 2 : 1,
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: canVote ? () => _castVote(opt.id!) : null,
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          isCorrect ? '${opt.label} (Correct)' : opt.label,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: isCorrect ? FontWeight.w600 : FontWeight.w500,
                                            color: isCorrect ? AppColors.accent : AppColors.ink,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '${opt.voteCount} (${(ratio * 100).round()}%)',
                                        style: const TextStyle(fontSize: 13, color: AppColors.greyText),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  LinearProgressIndicator(
                                    value: ratio,
                                    minHeight: 8,
                                    backgroundColor: AppColors.surfaceLight,
                                    color: AppColors.accent,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
    );
  }
}
