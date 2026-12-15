import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:snippet_vault_client/snippet_vault_client.dart';

import '../services/snippet_repository.dart';
import '../theme/app_theme.dart';

class SnippetHomeScreen extends StatefulWidget {
  const SnippetHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final SnippetRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<SnippetHomeScreen> createState() => _SnippetHomeScreenState();
}

class _SnippetHomeScreenState extends State<SnippetHomeScreen> {
  bool _loading = true;
  List<Snippet> _snippets = const [];

  final _searchController = TextEditingController();
  final _titleController = TextEditingController();
  final _langController = TextEditingController(text: 'dart');
  final _tagsController = TextEditingController();
  final _codeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _titleController.dispose();
    _langController.dispose();
    _tagsController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final rows = await widget.repository.listSnippets(
      query: _searchController.text.trim().isEmpty
          ? null
          : _searchController.text.trim(),
    );
    if (!mounted) return;
    setState(() {
      _snippets = rows;
      _loading = false;
    });
  }

  Future<void> _saveSnippet() async {
    final title = _titleController.text.trim();
    final code = _codeController.text;
    if (title.isEmpty || code.trim().isEmpty) return;
    final tags = _tagsController.text
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    await widget.repository.createSnippet(
      title: title,
      language: _langController.text.trim(),
      code: code,
      tags: tags,
    );
    _titleController.clear();
    _codeController.clear();
    _tagsController.clear();
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Snippet Vault'),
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
                              'Save Code Snippet',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _titleController,
                              decoration: const InputDecoration(
                                labelText: 'Title',
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _langController,
                                    decoration: const InputDecoration(
                                      labelText: 'Language',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller: _tagsController,
                                    decoration: const InputDecoration(
                                      labelText: 'Tags (comma-separated)',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _codeController,
                              minLines: 3,
                              maxLines: 6,
                              decoration: const InputDecoration(
                                labelText: 'Code',
                                alignLabelWithHint: true,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _saveSnippet,
                              child: const Text('Save Snippet'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        labelText: 'Search title, tags, or code',
                        prefixIcon: Icon(Icons.search),
                      ),
                      onSubmitted: (_) => _loadAll(),
                    ),
                    const SizedBox(height: 12),
                    ..._snippets.map(
                      (s) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text('${s.title} (${s.language})'),
                            subtitle: Text(s.code, maxLines: 2),
                            trailing: IconButton(
                              tooltip: 'Copy code',
                              onPressed: () => Clipboard.setData(
                                ClipboardData(text: s.code),
                              ),
                              icon: const Icon(Icons.copy),
                            ),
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
