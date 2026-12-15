import 'package:certificate_generator_client/certificate_generator_client.dart';
import 'package:flutter/material.dart';

import '../services/certificate_repository.dart';
import '../theme/app_theme.dart';

class CertificateHomeScreen extends StatefulWidget {
  const CertificateHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final CertificateRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<CertificateHomeScreen> createState() => _CertificateHomeScreenState();
}

class _CertificateHomeScreenState extends State<CertificateHomeScreen> {
  bool _loading = true;
  List<Certificate> _certs = const [];
  String? _verifyResult;

  final _eventController = TextEditingController(text: 'Annual Tech Summit');
  final _namesController = TextEditingController();
  final _verifyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _eventController.dispose();
    _namesController.dispose();
    _verifyController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final certs = await widget.repository.listCertificates();
    if (!mounted) return;
    setState(() {
      _certs = certs;
      _loading = false;
    });
  }

  Future<void> _generateBulk() async {
    final event = _eventController.text.trim();
    final names = _namesController.text
        .split('\n')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (event.isEmpty || names.isEmpty) return;

    final tmpl = await widget.repository.createTemplate(
      eventName: event,
      issuerName: 'Organizing Committee',
      bodyText: 'For active participation.',
    );
    await widget.repository.issueBulk(
      templateId: tmpl.id!,
      recipientNames: names,
    );
    _namesController.clear();
    await _loadAll();
  }

  Future<void> _verify() async {
    final found = await widget.repository.verifyByCode(
      _verifyController.text.trim(),
    );
    if (!mounted) return;
    setState(() {
      _verifyResult = found == null
          ? 'No certificate found for this code.'
          : 'Verified: ${found.recipientName} — ${found.eventName}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Certificate Generator'),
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
                              'Generate Bulk Certificates',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _eventController,
                              decoration: const InputDecoration(
                                labelText: 'Event name',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _namesController,
                              minLines: 3,
                              maxLines: 6,
                              decoration: const InputDecoration(
                                labelText: 'Recipient names (one per line)',
                                alignLabelWithHint: true,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _generateBulk,
                              child: const Text('Generate Certificates'),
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
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _verifyController,
                                    decoration: const InputDecoration(
                                      labelText: 'Verify certificate ID',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                OutlinedButton(
                                  onPressed: _verify,
                                  child: const Text('Verify'),
                                ),
                              ],
                            ),
                            if (_verifyResult != null) ...[
                              const SizedBox(height: 8),
                              Text(_verifyResult!),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._certs.map(
                      (c) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text(c.recipientName),
                            subtitle: Text('${c.eventName} • ${c.verificationCode}'),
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
