import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'auth_helper.dart';
import 'text_search_engine.dart';

class DocumentEndpoint extends Endpoint {
  static const int maxCharacters = 200000;
  static const int maxPdfBytes = 5 * 1024 * 1024;

  Future<NoteDocument> uploadNote(
    Session session, {
    required String title,
    required String rawText,
    String sourceType = 'text',
  }) async {
    final userId = requireAuthUserId(session);
    final cleanTitle = title.trim();
    final cleanText = rawText.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 140) {
      throw ArgumentError('Title must be between 1 and 140 characters.');
    }
    if (cleanText.isEmpty) {
      throw ArgumentError('Note content cannot be empty.');
    }
    if (cleanText.length > maxCharacters) {
      throw ArgumentError('Note exceeds maximum size of $maxCharacters chars.');
    }

    final chunks = TextSearchEngine.chunkText(cleanText);
    if (chunks.isEmpty) {
      throw ArgumentError('Note produced no searchable text chunks.');
    }

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final doc = await NoteDocument.db.insertRow(
        session,
        NoteDocument(
          ownerId: userId,
          title: cleanTitle,
          sourceType: sourceType == 'pdf' ? 'pdf' : 'text',
          rawText: cleanText,
          chunkCount: chunks.length,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      final chunkRows = <NoteChunk>[];
      for (var i = 0; i < chunks.length; i++) {
        final content = chunks[i];
        final embedding = TextSearchEngine.computeEmbedding(
          '$cleanTitle\n$content',
        );
        chunkRows.add(
          NoteChunk(
            documentId: doc.id!,
            ownerId: userId,
            chunkIndex: i,
            content: content,
            embeddingJson: jsonEncode(embedding),
            tokenCount: TextSearchEngine.tokenize(content).length,
          ),
        );
      }
      await NoteChunk.db.insert(
        session,
        chunkRows,
        transaction: transaction,
      );
      return doc;
    });
  }

  Future<NoteDocument> uploadPdfNote(
    Session session, {
    required String title,
    required ByteData pdfBytes,
  }) async {
    requireAuthUserId(session);
    if (pdfBytes.lengthInBytes == 0 || pdfBytes.lengthInBytes > maxPdfBytes) {
      throw ArgumentError('PDF size must be between 1 byte and 5 MB.');
    }
    final bytes = pdfBytes.buffer.asUint8List(
      pdfBytes.offsetInBytes,
      pdfBytes.lengthInBytes,
    );
    final extracted = TextSearchEngine.extractTextFromPdfBytes(bytes);
    return uploadNote(
      session,
      title: title,
      rawText: extracted,
      sourceType: 'pdf',
    );
  }

  Future<List<NoteDocument>> listNotes(Session session) async {
    final userId = requireAuthUserId(session);
    return NoteDocument.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.updatedAt.desc()],
    );
  }

  Future<NoteDocument> getNote(Session session, int documentId) async {
    final userId = requireAuthUserId(session);
    final doc = await NoteDocument.db.findById(session, documentId);
    if (doc == null || doc.ownerId != userId) {
      throw Exception('Note not found.');
    }
    return doc;
  }

  Future<bool> deleteNote(Session session, int documentId) async {
    final userId = requireAuthUserId(session);
    final doc = await NoteDocument.db.findById(session, documentId);
    if (doc == null || doc.ownerId != userId) {
      throw Exception('Note not found.');
    }
    await session.db.transaction((transaction) async {
      await NoteChunk.db.deleteWhere(
        session,
        where: (t) => t.documentId.equals(documentId) & t.ownerId.equals(userId),
        transaction: transaction,
      );
      await NoteDocument.db.deleteRow(
        session,
        doc,
        transaction: transaction,
      );
    });
    return true;
  }
}
