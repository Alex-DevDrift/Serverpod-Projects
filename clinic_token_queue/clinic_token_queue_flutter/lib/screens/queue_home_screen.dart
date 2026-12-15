import 'package:clinic_token_queue_client/clinic_token_queue_client.dart';
import 'package:flutter/material.dart';

import '../services/queue_repository.dart';
import '../theme/app_theme.dart';

class QueueHomeScreen extends StatefulWidget {
  const QueueHomeScreen({super.key, required this.repository});

  final QueueRepository repository;

  @override
  State<QueueHomeScreen> createState() => _QueueHomeScreenState();
}

class _QueueHomeScreenState extends State<QueueHomeScreen> {
  Counter? _counter;
  String? _doctorToken;
  QueueBoardState? _board;

  final _counterNameController = TextEditingController(text: 'General OPD 1');
  final _counterCodeController = TextEditingController(text: 'OPD1');
  final _patientLabelController = TextEditingController();

  @override
  void dispose() {
    _counterNameController.dispose();
    _counterCodeController.dispose();
    _patientLabelController.dispose();
    super.dispose();
  }

  Future<void> _openCounter() async {
    final res = await widget.repository.createCounter(
      name: _counterNameController.text.trim(),
      code: _counterCodeController.text.trim(),
    );
    final board = await widget.repository.getBoard(res.counter.id!);
    if (!mounted) return;
    setState(() {
      _counter = res.counter;
      _doctorToken = res.doctorToken;
      _board = board;
    });
  }

  Future<void> _takeToken() async {
    if (_counter?.id == null) return;
    final label = _patientLabelController.text.trim();
    if (label.isEmpty) return;
    await widget.repository.issueToken(
      counterId: _counter!.id!,
      patientLabel: label,
    );
    _patientLabelController.clear();
    await _refreshBoard();
  }

  Future<void> _callNext() async {
    if (_counter?.id == null || _doctorToken == null) return;
    await widget.repository.callNext(
      counterId: _counter!.id!,
      doctorToken: _doctorToken!,
    );
    await _refreshBoard();
  }

  Future<void> _refreshBoard() async {
    if (_counter?.id == null) return;
    final board = await widget.repository.getBoard(_counter!.id!);
    if (!mounted) return;
    setState(() => _board = board);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clinic Token Queue'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          if (_counter != null)
            IconButton(
              tooltip: 'Refresh board',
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
              if (_counter == null)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Start Clinic Counter',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _counterNameController,
                          decoration: const InputDecoration(
                            labelText: 'Counter name',
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _counterCodeController,
                          decoration: const InputDecoration(
                            labelText: 'Counter code',
                          ),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: _openCounter,
                          child: const Text('Open Counter'),
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                if (_board != null)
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
                                  _board!.calledToken == null
                                      ? 'Now Serving: None'
                                      : 'Now Serving: #${_board!.calledToken!.tokenNumber} (${_board!.calledToken!.patientLabel})',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.accent,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Waiting: ${_board!.waitingTokens.length} • Est. wait: ${_board!.estimatedWaitMinutes} min • Done: ${_board!.completedTodayCount}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppTheme.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (_doctorToken != null)
                            ElevatedButton(
                              onPressed: _callNext,
                              child: const Text('Call Next'),
                            ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _patientLabelController,
                            decoration: const InputDecoration(
                              labelText: 'Visitor label',
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: _takeToken,
                          child: const Text('Take Token'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (_board != null)
                  ..._board!.waitingTokens.map(
                    (t) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          leading: Text('#${t.tokenNumber}'),
                          title: Text(t.patientLabel),
                          trailing: Text(t.status.toUpperCase()),
                        ),
                      ),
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
