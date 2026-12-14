import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notes_sync_client/notes_sync_client.dart';
import 'package:notes_sync/screens/notes_home_screen.dart';
import 'package:notes_sync/services/notes_repository.dart';
import 'package:notes_sync/theme/app_theme.dart';

class FakeNotesRepository implements NotesRepository {
  final List<Note> _notes = [];
  int _nextId = 1;
  UserProfile _profile = UserProfile(
    userId: 'user-104',
    displayName: 'Student Member 104',
    createdAt: DateTime.utc(2026, 1, 1),
    updatedAt: DateTime.utc(2026, 1, 1),
  );

  @override
  Future<List<Note>> listNotes() async {
    final copy = List<Note>.from(_notes);
    copy.sort((a, b) {
      if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
      return b.updatedAt.compareTo(a.updatedAt);
    });
    return copy;
  }

  @override
  Future<List<Note>> searchNotes(String query) async {
    final q = query.trim().toLowerCase();
    final all = await listNotes();
    if (q.isEmpty) return all;
    return all
        .where((n) =>
            n.title.toLowerCase().contains(q) ||
            n.body.toLowerCase().contains(q))
        .toList();
  }

  @override
  Future<Note> createNote({
    required String title,
    required String body,
    required bool pinned,
  }) async {
    final now = DateTime.now().toUtc();
    final note = Note(
      id: _nextId++,
      ownerId: 'user-104',
      title: title,
      body: body,
      pinned: pinned,
      createdAt: now,
      updatedAt: now,
    );
    _notes.add(note);
    return note;
  }

  @override
  Future<Note> updateNote({
    required int noteId,
    required String title,
    required String body,
    required bool pinned,
  }) async {
    final idx = _notes.indexWhere((n) => n.id == noteId);
    final updated = Note(
      id: noteId,
      ownerId: _notes[idx].ownerId,
      title: title,
      body: body,
      pinned: pinned,
      createdAt: _notes[idx].createdAt,
      updatedAt: DateTime.now().toUtc(),
    );
    _notes[idx] = updated;
    return updated;
  }

  @override
  Future<bool> deleteNote(int noteId) async {
    _notes.removeWhere((n) => n.id == noteId);
    return true;
  }

  @override
  Future<UserProfile> getProfile() async => _profile;

  @override
  Future<UserProfile> updateProfile(String displayName) async {
    _profile = UserProfile(
      userId: _profile.userId,
      displayName: displayName.trim(),
      createdAt: _profile.createdAt,
      updatedAt: DateTime.now().toUtc(),
    );
    return _profile;
  }

  @override
  Future<void> signOut() async {}
}

void main() {
  testWidgets('NotesHomeScreen shows empty state, creates, pins, and searches notes', (
    tester,
  ) async {
    final repo = FakeNotesRepository();

    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: NotesHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No notes yet'), findsOneWidget);

    // Create a note via the New Note button.
    await tester.tap(find.text('New Note'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Title'),
      'Study Plan',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Body'),
      'Review Serverpod ORM',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Study Plan'), findsOneWidget);
    expect(find.text('Review Serverpod ORM'), findsOneWidget);

    // Pin the note.
    await tester.tap(find.byTooltip('Pin note'));
    await tester.pumpAndSettle();
    expect(find.text('Pinned'), findsOneWidget);

    // Switch to Search tab and search.
    await tester.tap(find.text('Search').first);
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Search notes'),
      'Serverpod',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Search'));
    await tester.pumpAndSettle();

    expect(find.text('Study Plan'), findsOneWidget);

    // Switch to Profile tab and verify displayName.
    await tester.tap(find.text('Profile').first);
    await tester.pumpAndSettle();
    expect(find.text('Account Profile'), findsOneWidget);
    expect(find.text('Member ID: user-104'), findsOneWidget);
  });
}
