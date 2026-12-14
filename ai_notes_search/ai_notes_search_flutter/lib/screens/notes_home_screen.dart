import 'dart:io';
import 'dart:typed_data';

import 'package:ai_notes_search_client/ai_notes_search_client.dart';
import 'package:flutter/material.dart';

import '../data/notes_repository.dart';
import '../theme/app_theme.dart';

class NotesHomeScreen extends StatefulWidget {
  const NotesHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final NotesRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<NotesHomeScreen> createState() => _NotesHomeScreenState();
}

class _NotesHomeScreenState extends State<NotesHomeScreen> {
  int _tabIndex = 0;
  bool _loading = true;
  String? _error;

  UserProfile? _profile;
  List<NoteDocument> _notes = const [];
  List<QuestionLog> _history = const [];
  List<ApiProviderSummary> _providers = const [];
  AskResult? _lastAsk;
  bool _asking = false;
  bool _uploading = false;
  bool _savingProvider = false;
  String _providerMode = 'local';

  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _filePathController = TextEditingController();
  final _questionController = TextEditingController();
  final _providerNameController = TextEditingController(text: 'ollama');
  final _baseUrlController = TextEditingController(
    text: 'http://localhost:11434',
  );
  final _modelNameController = TextEditingController(text: 'llama3.2');
  final _apiKeyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _filePathController.dispose();
    _questionController.dispose();
    _providerNameController.dispose();
    _baseUrlController.dispose();
    _modelNameController.dispose();
    _apiKeyController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final profile = await widget.repository.getOrCreateProfile();
      final notes = await widget.repository.listNotes();
      final history = await widget.repository.history();
      final providers = await widget.repository.listProviders();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _notes = notes;
        _history = history;
        _providers = providers;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _submitTextNote() async {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    if (title.isEmpty || body.isEmpty) {
      _showMessage('Please enter both a title and note text.', isError: true);
      return;
    }
    setState(() => _uploading = true);
    try {
      await widget.repository.uploadNote(title: title, rawText: body);
      _titleController.clear();
      _bodyController.clear();
      await _loadAll();
      if (!mounted) return;
      setState(() => _tabIndex = 0);
      _showMessage('Note uploaded and indexed locally.');
    } catch (e) {
      _showMessage(e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _submitFileNote() async {
    final path = _filePathController.text.trim();
    if (path.isEmpty) {
      _showMessage('Enter a local .txt, .md, or .pdf file path.', isError: true);
      return;
    }
    setState(() => _uploading = true);
    try {
      final file = File(path);
      if (!await file.exists()) {
        throw Exception('File not found: $path');
      }
      final fileName = file.uri.pathSegments.isNotEmpty
          ? file.uri.pathSegments.last
          : 'Uploaded Note';
      final title = _titleController.text.trim().isNotEmpty
          ? _titleController.text.trim()
          : fileName;

      if (path.toLowerCase().endsWith('.pdf')) {
        final bytes = await file.readAsBytes();
        await widget.repository.uploadPdfNote(
          title: title,
          pdfBytes: ByteData.sublistView(bytes),
        );
      } else {
        final content = await file.readAsString();
        await widget.repository.uploadNote(title: title, rawText: content);
      }
      _titleController.clear();
      _filePathController.clear();
      await _loadAll();
      if (!mounted) return;
      setState(() => _tabIndex = 0);
      _showMessage('File indexed locally.');
    } catch (e) {
      _showMessage(e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _deleteNote(NoteDocument doc) async {
    if (doc.id == null) return;
    try {
      await widget.repository.deleteNote(doc.id!);
      await _loadAll();
      _showMessage('Deleted "${doc.title}".');
    } catch (e) {
      _showMessage(e.toString(), isError: true);
    }
  }

  Future<void> _askQuestion() async {
    final q = _questionController.text.trim();
    if (q.isEmpty) {
      _showMessage('Enter a question to search your notes.', isError: true);
      return;
    }
    setState(() => _asking = true);
    try {
      final res = await widget.repository.ask(q);
      final history = await widget.repository.history();
      if (!mounted) return;
      setState(() {
        _lastAsk = res;
        _history = history;
      });
    } catch (e) {
      _showMessage(e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _asking = false);
    }
  }

  void _showMessage(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? AppTheme.danger : AppTheme.accent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Notes Search'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          if (_profile != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Center(
                child: Text(
                  _profile!.displayName,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ),
            ),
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
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _error!,
                          style: const TextStyle(color: AppTheme.danger),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: _loadAll,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 880),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: IndexedStack(
                        index: _tabIndex,
                        children: [
                          _buildNotesTab(),
                          _buildUploadTab(),
                          _buildAskTab(),
                          _buildHistoryTab(),
                          _buildProvidersTab(),
                        ],
                      ),
                    ),
                  ),
                ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppTheme.border)),
        ),
        child: NavigationBar(
          backgroundColor: AppTheme.background,
          indicatorColor: AppTheme.surfaceMuted,
          selectedIndex: _tabIndex,
          onDestinationSelected: (i) => setState(() => _tabIndex = i),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.description_outlined),
              label: 'My Notes',
            ),
            NavigationDestination(
              icon: Icon(Icons.upload_file_outlined),
              label: 'Upload',
            ),
            NavigationDestination(
              icon: Icon(Icons.search),
              label: 'Ask',
            ),
            NavigationDestination(
              icon: Icon(Icons.history),
              label: 'History',
            ),
            NavigationDestination(
              icon: Icon(Icons.tune),
              label: 'Providers',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesTab() {
    if (_notes.isEmpty) {
      return Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'No notes uploaded yet',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Upload study or work notes to search them locally.',
                  style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => setState(() => _tabIndex = 1),
                  child: const Text('Upload First Note'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: _notes.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final doc = _notes[index];
        final preview = doc.rawText.length > 180
            ? '${doc.rawText.substring(0, 180).trimRight()}...'
            : doc.rawText;
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        doc.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceMuted,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: AppTheme.border),
                      ),
                      child: Text(
                        '${doc.sourceType.toUpperCase()} • ${doc.chunkCount} chunks',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: 'Delete note',
                      onPressed: () => _deleteNote(doc),
                      icon: const Icon(
                        Icons.delete_outline,
                        color: AppTheme.danger,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  preview,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildUploadTab() {
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Upload Note Text',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Notes are split into chunks and indexed with local vector embeddings.',
                  style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Note title',
                    hintText: 'e.g. Distributed Systems Lecture 4',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _bodyController,
                  minLines: 6,
                  maxLines: 12,
                  decoration: const InputDecoration(
                    labelText: 'Note content',
                    hintText: 'Paste study notes or documentation here...',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _uploading ? null : _submitTextNote,
                  child: Text(_uploading ? 'Indexing...' : 'Save & Index Note'),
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
                  'Import Local File (.txt, .md, .pdf)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _filePathController,
                  decoration: const InputDecoration(
                    labelText: 'Local file path',
                    hintText: r'C:\path\to\notes.txt',
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: _uploading ? null : _submitFileNote,
                  child: const Text('Import & Index File'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAskTab() {
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Ask Over Your Notes',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                const Text(
                  '100% local keyword + semantic search with cited matching chunks.',
                  style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _questionController,
                  decoration: const InputDecoration(
                    labelText: 'Your question',
                    hintText: 'e.g. How do B-tree indexes help query plans?',
                  ),
                  onSubmitted: (_) => _askQuestion(),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _asking ? null : _askQuestion,
                  child: Text(_asking ? 'Searching...' : 'Search Notes'),
                ),
              ],
            ),
          ),
        ),
        if (_lastAsk != null) ...[
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Answer Summary (Local Grounded Search)',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _lastAsk!.answerSummary,
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (_lastAsk!.hits.isNotEmpty)
            ..._lastAsk!.hits.map(
              (hit) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${hit.documentTitle} (Chunk #${hit.chunkIndex + 1})',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.accent,
                                ),
                              ),
                            ),
                            Text(
                              'Score: ${hit.score.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _HighlightedChunkText(
                          text: hit.content,
                          terms: hit.matchedTerms,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ],
    );
  }

  Future<void> _saveProvider() async {
    setState(() => _savingProvider = true);
    try {
      await widget.repository.saveProvider(
        providerName: _providerNameController.text.trim(),
        mode: _providerMode,
        baseUrl: _baseUrlController.text.trim(),
        modelName: _modelNameController.text.trim(),
        apiKey: _apiKeyController.text.trim(),
        activate: true,
      );
      _apiKeyController.clear();
      await _loadAll();
      _showMessage('Provider saved and activated.');
    } catch (e) {
      _showMessage(e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _savingProvider = false);
    }
  }

  Future<void> _activateProvider(int id) async {
    try {
      await widget.repository.setActiveProvider(id);
      await _loadAll();
    } catch (e) {
      _showMessage(e.toString(), isError: true);
    }
  }

  Future<void> _deleteProvider(int id) async {
    try {
      await widget.repository.deleteProvider(id);
      await _loadAll();
    } catch (e) {
      _showMessage(e.toString(), isError: true);
    }
  }

  Widget _buildProvidersTab() {
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'API Provider Setup (Local or External)',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Add a local endpoint (e.g. Ollama) or external provider with your own API key.',
                  style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'local', label: Text('Local')),
                    ButtonSegment(value: 'external', label: Text('External')),
                  ],
                  selected: {_providerMode},
                  onSelectionChanged: (values) {
                    final next = values.first;
                    setState(() {
                      _providerMode = next;
                      if (next == 'local') {
                        _providerNameController.text = 'ollama';
                        _baseUrlController.text = 'http://localhost:11434';
                        _modelNameController.text = 'llama3.2';
                      } else {
                        _providerNameController.text = 'openai';
                        _baseUrlController.text = 'https://api.openai.com/v1';
                        _modelNameController.text = 'gpt-4o-mini';
                      }
                    });
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _providerNameController,
                  decoration: const InputDecoration(
                    labelText: 'Provider name',
                    hintText: 'ollama, openai, gemini, custom',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _baseUrlController,
                  decoration: const InputDecoration(
                    labelText: 'Base URL',
                    hintText: 'http://localhost:11434 or https://api.openai.com/v1',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _modelNameController,
                  decoration: const InputDecoration(
                    labelText: 'Model name',
                    hintText: 'llama3.2 or gpt-4o-mini',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _apiKeyController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: _providerMode == 'local'
                        ? 'API key (optional for local)'
                        : 'API key',
                    hintText: 'Paste your own API key',
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _savingProvider ? null : _saveProvider,
                  child: Text(
                    _savingProvider ? 'Saving...' : 'Save & Activate Provider',
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (_providers.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Using built-in local keyword + semantic search (no external API configured).',
                style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
              ),
            ),
          )
        else
          ..._providers.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${p.providerName} (${p.mode.toUpperCase()}) • ${p.modelName}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${p.baseUrl} • Key: ${p.hasApiKey ? p.maskedApiKey : 'None'}',
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (p.isActive)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDCFCE7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Active',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.accent,
                            ),
                          ),
                        )
                      else if (p.id != null)
                        OutlinedButton(
                          onPressed: () => _activateProvider(p.id!),
                          child: const Text('Activate'),
                        ),
                      if (p.id != null) ...[
                        const SizedBox(width: 8),
                        IconButton(
                          tooltip: 'Delete provider',
                          onPressed: () => _deleteProvider(p.id!),
                          icon: const Icon(
                            Icons.delete_outline,
                            color: AppTheme.danger,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHistoryTab() {
    if (_history.isEmpty) {
      return const Center(
        child: Text(
          'No questions asked yet.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      );
    }
    return ListView.separated(
      itemCount: _history.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = _history[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.question,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Text(
                  item.answerSummary,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HighlightedChunkText extends StatelessWidget {
  const _HighlightedChunkText({
    required this.text,
    required this.terms,
  });

  final String text;
  final List<String> terms;

  @override
  Widget build(BuildContext context) {
    if (terms.isEmpty) {
      return Text(text);
    }
    final pattern = RegExp(
      terms.map(RegExp.escape).join('|'),
      caseSensitive: false,
    );
    final spans = <TextSpan>[];
    var start = 0;
    for (final match in pattern.allMatches(text)) {
      if (match.start > start) {
        spans.add(TextSpan(text: text.substring(start, match.start)));
      }
      spans.add(
        TextSpan(
          text: match.group(0),
          style: const TextStyle(
            backgroundColor: Color(0xFFDCFCE7),
            color: AppTheme.accent,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
      start = match.end;
    }
    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start)));
    }
    return Text.rich(TextSpan(children: spans));
  }
}
