import 'package:flutter/material.dart';
import 'package:survey_forms_client/survey_forms_client.dart';

import '../services/form_repository.dart';
import '../theme/app_theme.dart';

class FormsHomeScreen extends StatefulWidget {
  const FormsHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final FormRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<FormsHomeScreen> createState() => _FormsHomeScreenState();
}

class _FormsHomeScreenState extends State<FormsHomeScreen> {
  bool _loading = true;
  List<SurveyForm> _forms = const [];
  final _titleController = TextEditingController();
  final _promptController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _promptController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final forms = await widget.repository.listMyForms();
    if (!mounted) return;
    setState(() {
      _forms = forms;
      _loading = false;
    });
  }

  Future<void> _createForm() async {
    final title = _titleController.text.trim();
    final prompt = _promptController.text.trim();
    if (title.isEmpty || prompt.isEmpty) return;
    await widget.repository.createForm(title: title, prompts: [prompt]);
    _titleController.clear();
    _promptController.clear();
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Survey Forms'),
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
                              'Create Survey',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _titleController,
                              decoration: const InputDecoration(
                                labelText: 'Form title',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _promptController,
                              decoration: const InputDecoration(
                                labelText: 'First question',
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _createForm,
                              child: const Text('Publish Form'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._forms.map(
                      (f) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text(f.title),
                            subtitle: Text(
                              'Code: ${f.shareCode} • ${f.isOpen ? 'OPEN' : 'CLOSED'}',
                            ),
                            trailing: f.isOpen
                                ? OutlinedButton(
                                    onPressed: () async {
                                      await widget.repository.closeForm(f.id!);
                                      await _loadAll();
                                    },
                                    child: const Text('Close'),
                                  )
                                : null,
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
