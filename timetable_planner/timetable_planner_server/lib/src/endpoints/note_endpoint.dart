import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// CRUD, pinning, and search endpoints for personal synced notes.
///
/// Every operation scopes strictly to the authenticated user's `userIdentifier`.
class NoteEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  String _requireUserId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw Exception('Authentication required.');
    }
    return userId;
  }

  /// Creates a new note owned by the authenticated user.
  Future<Note> create(
    Session session,
    String title,
    String body, {
    bool pinned = false,
  }) async {
    final userId = _requireUserId(session);
    final cleanTitle = title.trim();
    final cleanBody = body.trim();
    if (cleanTitle.isEmpty && cleanBody.isEmpty) {
      throw Exception('Note cannot be completely empty.');
    }
    if (cleanTitle.length > 200) {
      throw Exception('Title must be 200 characters or fewer.');
    }

    final now = DateTime.now().toUtc();
    return Note.db.insertRow(
      session,
      Note(
        ownerId: userId,
        title: cleanTitle.isEmpty ? 'Untitled' : cleanTitle,
        body: cleanBody,
        pinned: pinned,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Reads a single note by ID only if owned by the authenticated user.
  Future<Note> getById(Session session, int noteId) async {
    final userId = _requireUserId(session);
    final note = await Note.db.findById(session, noteId);
    if (note == null || note.ownerId != userId) {
      throw Exception('Note not found.');
    }
    return note;
  }

  /// Updates an existing note owned by the authenticated user.
  Future<Note> update(
    Session session,
    int noteId,
    String title,
    String body,
    bool pinned,
  ) async {
    final userId = _requireUserId(session);
    final existing = await Note.db.findById(session, noteId);
    if (existing == null || existing.ownerId != userId) {
      throw Exception('Note not found.');
    }

    final cleanTitle = title.trim();
    final cleanBody = body.trim();
    if (cleanTitle.isEmpty && cleanBody.isEmpty) {
      throw Exception('Note cannot be completely empty.');
    }
    if (cleanTitle.length > 200) {
      throw Exception('Title must be 200 characters or fewer.');
    }

    existing.title = cleanTitle.isEmpty ? 'Untitled' : cleanTitle;
    existing.body = cleanBody;
    existing.pinned = pinned;
    existing.updatedAt = DateTime.now().toUtc();
    return Note.db.updateRow(session, existing);
  }

  /// Deletes a note owned by the authenticated user.
  Future<bool> delete(Session session, int noteId) async {
    final userId = _requireUserId(session);
    final existing = await Note.db.findById(session, noteId);
    if (existing == null || existing.ownerId != userId) {
      throw Exception('Note not found.');
    }
    await Note.db.deleteRow(session, existing);
    return true;
  }

  /// Lists all notes owned by the authenticated user, pinned first then newest.
  Future<List<Note>> list(Session session) async {
    final userId = _requireUserId(session);
    return Note.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [
        t.pinned.desc(),
        t.updatedAt.desc(),
      ],
    );
  }

  /// Searches the authenticated user's notes by title or body.
  Future<List<Note>> search(Session session, String query) async {
    final userId = _requireUserId(session);
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return list(session);
    }
    final pattern = '%$trimmed%';
    return Note.db.find(
      session,
      where: (t) =>
          t.ownerId.equals(userId) &
          (t.title.ilike(pattern) | t.body.ilike(pattern)),
      orderByList: (t) => [
        t.pinned.desc(),
        t.updatedAt.desc(),
      ],
    );
  }
}
