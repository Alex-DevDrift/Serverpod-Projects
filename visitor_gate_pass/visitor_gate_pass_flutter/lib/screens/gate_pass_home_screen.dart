import 'package:flutter/material.dart';
import 'package:visitor_gate_pass_client/visitor_gate_pass_client.dart';

import '../services/pass_repository.dart';
import '../theme/app_theme.dart';

class GatePassHomeScreen extends StatefulWidget {
  const GatePassHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final PassRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<GatePassHomeScreen> createState() => _GatePassHomeScreenState();
}

class _GatePassHomeScreenState extends State<GatePassHomeScreen> {
  bool _loading = true;
  List<VisitorPass> _passes = const [];
  List<VisitLog> _inside = const [];

  final _visitorController = TextEditingController();
  final _purposeController = TextEditingController(text: 'Meeting');
  final _checkInCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _visitorController.dispose();
    _purposeController.dispose();
    _checkInCodeController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final passes = await widget.repository.listMyPasses();
    final inside = await widget.repository.insideNow();
    if (!mounted) return;
    setState(() {
      _passes = passes;
      _inside = inside;
      _loading = false;
    });
  }

  Future<void> _createPass() async {
    final label = _visitorController.text.trim();
    if (label.isEmpty) return;
    await widget.repository.createPass(
      visitorLabel: label,
      purpose: _purposeController.text.trim(),
    );
    _visitorController.clear();
    await _loadAll();
  }

  Future<void> _checkIn() async {
    final code = _checkInCodeController.text.trim();
    if (code.isEmpty) return;
    await widget.repository.checkIn(code);
    _checkInCodeController.clear();
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visitor Gate Pass'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loadAll,
            icon: const Icon(Icons.refresh),
          ),
          if (widget.onSignOut != null)
            IconButton(
              tooltip: 'Sign out',
              onPressed: widget.onSignOut,
              icon: const Icon(Icons.logout),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Issue Visitor Pass',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _visitorController,
                              decoration: const InputDecoration(
                                labelText: 'Visitor label',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _purposeController,
                              decoration: const InputDecoration(
                                labelText: 'Purpose',
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _createPass,
                              child: const Text('Create Pass'),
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
                                controller: _checkInCodeController,
                                decoration: const InputDecoration(
                                  labelText: 'Gate check-in code',
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton(
                              onPressed: _checkIn,
                              child: const Text('Check In'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Inside Now (${_inside.length})',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._inside.map(
                      (log) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text(log.visitorLabel),
                            subtitle: Text(log.passCode),
                            trailing: OutlinedButton(
                              onPressed: () async {
                                await widget.repository.checkOut(log.id!);
                                await _loadAll();
                              },
                              child: const Text('Check Out'),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Issued Passes',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._passes.map(
                      (p) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text('${p.visitorLabel} • ${p.passCode}'),
                            subtitle: Text(p.status.toUpperCase()),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
