import 'package:flutter/material.dart';
import 'package:notes_sync_client/notes_sync_client.dart';

import '../services/notes_repository.dart';
import '../theme/app_theme.dart';
import 'note_editor_screen.dart';

class NotesHomeScreen extends StatefulWidget {
  final NotesRepository repository;

  const NotesHomeScreen({
    super.key,
    required this.repository,
  });

  @override
  State<NotesHomeScreen> createState() => _NotesHomeScreenState();
}

class _NotesHomeScreenState extends State<NotesHomeScreen> {
  int _selectedIndex = 0;

  List<Note> _notes = [];
  bool _loadingNotes = true;
  String? _notesError;

  final TextEditingController _searchController = TextEditingController();
  List<Note> _searchResults = [];
  bool _searching = false;
  bool _hasSearched = false;

  UserProfile? _profile;
  final TextEditingController _displayNameController = TextEditingController();
  bool _loadingProfile = true;
  bool _savingProfile = false;
  String? _profileMessage;

  @override
  void initState() {
    super.initState();
    _loadNotes();
    _loadProfile();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _displayNameController.dispose();
    super.dispose();
  }

  Future<void> _loadNotes() async {
    setState(() {
      _loadingNotes = true;
      _notesError = null;
    });
    try {
      final notes = await widget.repository.listNotes();
      if (mounted) {
        setState(() {
          _notes = notes;
          _loadingNotes = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _notesError = e.toString().replaceFirst('Exception: ', '');
          _loadingNotes = false;
        });
      }
    }
  }

  Future<void> _runSearch(String query) async {
    setState(() {
      _searching = true;
      _hasSearched = true;
    });
    try {
      final results = await widget.repository.searchNotes(query);
      if (mounted) {
        setState(() {
          _searchResults = results;
          _searching = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _searching = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Search failed: $e')),
        );
      }
    }
  }

  Future<void> _loadProfile() async {
    setState(() => _loadingProfile = true);
    try {
      final profile = await widget.repository.getProfile();
      if (mounted) {
        setState(() {
          _profile = profile;
          _displayNameController.text = profile.displayName;
          _loadingProfile = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _loadingProfile = false;
          _profileMessage = e.toString().replaceFirst('Exception: ', '');
        });
      }
    }
  }

  Future<void> _saveProfile() async {
    setState(() {
      _savingProfile = true;
      _profileMessage = null;
    });
    try {
      final updated = await widget.repository.updateProfile(
        _displayNameController.text,
      );
      if (mounted) {
        setState(() {
          _profile = updated;
          _savingProfile = false;
          _profileMessage = 'Profile updated.';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _savingProfile = false;
          _profileMessage = e.toString().replaceFirst('Exception: ', '');
        });
      }
    }
  }

  Future<void> _togglePin(Note note) async {
    try {
      await widget.repository.updateNote(
        noteId: note.id!,
        title: note.title,
        body: note.body,
        pinned: !note.pinned,
      );
      await _loadNotes();
      if (_hasSearched) {
        await _runSearch(_searchController.text);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update pin: $e')),
        );
      }
    }
  }

  Future<void> _openEditor([Note? note]) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => NoteEditorScreen(
          repository: widget.repository,
          existingNote: note,
        ),
      ),
    );
    if (changed == true) {
      await _loadNotes();
      if (_hasSearched) {
        await _runSearch(_searchController.text);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 720;

    final bodyContent = IndexedStack(
      index: _selectedIndex,
      children: [
        _buildNotesTab(),
        _buildSearchTab(),
        _buildProfileTab(),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _selectedIndex == 0
              ? 'Notes'
              : _selectedIndex == 1
                  ? 'Search'
                  : 'Profile',
        ),
        actions: [
          if (_selectedIndex == 0)
            IconButton(
              tooltip: 'Sync notes',
              onPressed: _loadingNotes ? null : _loadNotes,
              icon: const Icon(Icons.refresh),
            ),
        ],
      ),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  backgroundColor: AppColors.surfaceLight,
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (i) => setState(() => _selectedIndex = i),
                  labelType: NavigationRailLabelType.all,
                  indicatorColor: AppColors.accent.withValues(alpha: 0.12),
                  selectedIconTheme: const IconThemeData(color: AppColors.accent),
                  selectedLabelTextStyle: const TextStyle(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.notes_outlined),
                      selectedIcon: Icon(Icons.notes),
                      label: Text('Notes'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.search),
                      label: Text('Search'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person),
                      label: Text('Profile'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: bodyContent),
              ],
            )
          : bodyContent,
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              backgroundColor: AppColors.background,
              indicatorColor: AppColors.accent.withValues(alpha: 0.12),
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.notes_outlined),
                  selectedIcon: Icon(Icons.notes, color: AppColors.accent),
                  label: 'Notes',
                ),
                NavigationDestination(
                  icon: Icon(Icons.search),
                  selectedIcon: Icon(Icons.search, color: AppColors.accent),
                  label: 'Search',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person, color: AppColors.accent),
                  label: 'Profile',
                ),
              ],
            ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton.extended(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              elevation: 0,
              onPressed: () => _openEditor(),
              icon: const Icon(Icons.add),
              label: const Text('New Note'),
            )
          : null,
    );
  }

  Widget _buildNotesTab() {
    if (_loadingNotes) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_notesError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _notesError!,
                style: const TextStyle(color: AppColors.danger),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _loadNotes,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    if (_notes.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.note_add_outlined, size: 48, color: AppColors.greyText),
              const SizedBox(height: 12),
              const Text(
                'No notes yet',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              const Text(
                'Create your first note to sync it across devices.',
                style: TextStyle(fontSize: 13, color: AppColors.greyText),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => _openEditor(),
                icon: const Icon(Icons.add),
                label: const Text('Create Note'),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadNotes,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
            itemCount: _notes.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) => _NoteCard(
              note: _notes[index],
              onTap: () => _openEditor(_notes[index]),
              onTogglePin: () => _togglePin(_notes[index]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      textInputAction: TextInputAction.search,
                      onSubmitted: _runSearch,
                      decoration: InputDecoration(
                        labelText: 'Search notes',
                        hintText: 'Search by title or body',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                tooltip: 'Clear search',
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {
                                    _searchResults = [];
                                    _hasSearched = false;
                                  });
                                },
                                icon: const Icon(Icons.close),
                              )
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _searching
                        ? null
                        : () => _runSearch(_searchController.text),
                    child: const Text('Search'),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: _searching
                  ? const Center(child: CircularProgressIndicator())
                  : !_hasSearched
                      ? const Center(
                          child: Text(
                            'Enter keywords to search your synced notes.',
                            style: TextStyle(fontSize: 13, color: AppColors.greyText),
                          ),
                        )
                      : _searchResults.isEmpty
                          ? const Center(
                              child: Text(
                                'No matching notes found.',
                                style: TextStyle(fontSize: 16, color: AppColors.greyText),
                              ),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: _searchResults.length,
                              separatorBuilder: (_, __) => const SizedBox(height: 10),
                              itemBuilder: (context, index) => _NoteCard(
                                note: _searchResults[index],
                                onTap: () => _openEditor(_searchResults[index]),
                                onTogglePin: () => _togglePin(_searchResults[index]),
                              ),
                            ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    if (_loadingProfile) {
      return const Center(child: CircularProgressIndicator());
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Account Profile',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Member ID: ${_profile?.userId ?? 'Unknown'}',
                    style: const TextStyle(fontSize: 13, color: AppColors.greyText),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _displayNameController,
                    enabled: !_savingProfile,
                    decoration: const InputDecoration(
                      labelText: 'Display Name',
                      hintText: 'Student Member 104',
                    ),
                  ),
                  if (_profileMessage != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _profileMessage!,
                      style: TextStyle(
                        fontSize: 13,
                        color: _profileMessage == 'Profile updated.'
                            ? AppColors.accent
                            : AppColors.danger,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _savingProfile ? null : _saveProfile,
                    child: Text(_savingProfile ? 'Saving...' : 'Save Profile'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: widget.repository.signOut,
                    icon: const Icon(Icons.logout, color: AppColors.danger),
                    label: const Text(
                      'Sign Out',
                      style: TextStyle(color: AppColors.danger),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;
  final VoidCallback onTogglePin;

  const _NoteCard({
    required this.note,
    required this.onTap,
    required this.onTogglePin,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (note.pinned) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceLight,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: AppColors.accent),
                            ),
                            child: const Text(
                              'Pinned',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Expanded(
                          child: Text(
                            note.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.ink,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    if (note.body.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        note.body,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.greyText,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                tooltip: note.pinned ? 'Unpin note' : 'Pin note',
                onPressed: onTogglePin,
                icon: Icon(
                  note.pinned ? Icons.push_pin : Icons.push_pin_outlined,
                  color: note.pinned ? AppColors.accent : AppColors.greyText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
