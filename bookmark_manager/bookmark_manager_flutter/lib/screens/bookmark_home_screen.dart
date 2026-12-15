import 'package:bookmark_manager_client/bookmark_manager_client.dart';
import 'package:flutter/material.dart';

import '../services/bookmark_repository.dart';
import '../theme/app_theme.dart';

class BookmarkHomeScreen extends StatefulWidget {
  const BookmarkHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final BookmarkRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<BookmarkHomeScreen> createState() => _BookmarkHomeScreenState();
}

class _BookmarkHomeScreenState extends State<BookmarkHomeScreen> {
  bool _loading = true;
  List<Bookmark> _bookmarks = const [];

  final _urlController = TextEditingController();
  final _titleController = TextEditingController();
  final _tagsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _urlController.dispose();
    _titleController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final list = await widget.repository.listBookmarks();
    if (!mounted) return;
    setState(() {
      _bookmarks = list;
      _loading = false;
    });
  }

  Future<void> _saveBookmark() async {
    final url = _urlController.text.trim();
    final title = _titleController.text.trim();
    if (url.isEmpty) return;
    final tags = _tagsController.text
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    await widget.repository.saveBookmark(url: url, title: title, tags: tags);
    _urlController.clear();
    _titleController.clear();
    _tagsController.clear();
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmark Manager'),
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
                              'Save Link',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _urlController,
                              decoration: const InputDecoration(
                                labelText: 'URL (https://...)',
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
                            TextField(
                              controller: _tagsController,
                              decoration: const InputDecoration(
                                labelText: 'Tags (comma-separated)',
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _saveBookmark,
                              child: const Text('Save Bookmark'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._bookmarks.map(
                      (b) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text(b.title),
                            subtitle: Text(
                              b.isDead ? '${b.url} • DEAD LINK' : b.url,
                              style: TextStyle(
                                color: b.isDead
                                    ? AppTheme.danger
                                    : AppTheme.textSecondary,
                              ),
                            ),
                            trailing: OutlinedButton(
                              onPressed: () async {
                                await widget.repository.checkLinkNow(b.id!);
                                await _loadAll();
                              },
                              child: const Text('Check'),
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
