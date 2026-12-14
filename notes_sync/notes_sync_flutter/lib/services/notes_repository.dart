import 'package:notes_sync_client/notes_sync_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

/// Abstraction over Serverpod endpoints for testability and clean UI separation.
abstract class NotesRepository {
  Future<List<Note>> listNotes();
  Future<List<Note>> searchNotes(String query);
  Future<Note> createNote({
    required String title,
    required String body,
    required bool pinned,
  });
  Future<Note> updateNote({
    required int noteId,
    required String title,
    required String body,
    required bool pinned,
  });
  Future<bool> deleteNote(int noteId);
  Future<UserProfile> getProfile();
  Future<UserProfile> updateProfile(String displayName);
  Future<void> signOut();
}

class ServerpodNotesRepository implements NotesRepository {
  final Client client;

  ServerpodNotesRepository(this.client);

  @override
  Future<List<Note>> listNotes() => client.note.list();

  @override
  Future<List<Note>> searchNotes(String query) => client.note.search(query);

  @override
  Future<Note> createNote({
    required String title,
    required String body,
    required bool pinned,
  }) =>
      client.note.create(title, body, pinned: pinned);

  @override
  Future<Note> updateNote({
    required int noteId,
    required String title,
    required String body,
    required bool pinned,
  }) =>
      client.note.update(noteId, title, body, pinned);

  @override
  Future<bool> deleteNote(int noteId) => client.note.delete(noteId);

  @override
  Future<UserProfile> getProfile() => client.profile.getProfile();

  @override
  Future<UserProfile> updateProfile(String displayName) =>
      client.profile.updateProfile(displayName);

  @override
  Future<void> signOut() async {
    await client.auth.signOutDevice();
  }
}
