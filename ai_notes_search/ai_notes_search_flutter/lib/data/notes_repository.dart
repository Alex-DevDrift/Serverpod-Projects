import 'dart:typed_data';

import 'package:ai_notes_search_client/ai_notes_search_client.dart';

abstract class NotesRepository {
  Future<UserProfile> getOrCreateProfile();
  Future<List<NoteDocument>> listNotes();
  Future<NoteDocument> uploadNote({
    required String title,
    required String rawText,
  });
  Future<NoteDocument> uploadPdfNote({
    required String title,
    required ByteData pdfBytes,
  });
  Future<bool> deleteNote(int documentId);
  Future<AskResult> ask(String question);
  Future<List<QuestionLog>> history();
  Future<List<ApiProviderSummary>> listProviders();
  Future<ApiProviderSummary> saveProvider({
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required String apiKey,
    bool activate = true,
  });
  Future<ApiProviderSummary> setActiveProvider(int configId);
  Future<bool> deleteProvider(int configId);
}

class ServerpodNotesRepository implements NotesRepository {
  ServerpodNotesRepository(this.client);

  final Client client;

  @override
  Future<UserProfile> getOrCreateProfile() =>
      client.profile.getOrCreateProfile();

  @override
  Future<List<NoteDocument>> listNotes() => client.document.listNotes();

  @override
  Future<NoteDocument> uploadNote({
    required String title,
    required String rawText,
  }) =>
      client.document.uploadNote(
        title: title,
        rawText: rawText,
        sourceType: 'text',
      );

  @override
  Future<NoteDocument> uploadPdfNote({
    required String title,
    required ByteData pdfBytes,
  }) =>
      client.document.uploadPdfNote(title: title, pdfBytes: pdfBytes);

  @override
  Future<bool> deleteNote(int documentId) =>
      client.document.deleteNote(documentId);

  @override
  Future<AskResult> ask(String question) => client.search.ask(question);

  @override
  Future<List<QuestionLog>> history() => client.search.history(limit: 20);

  @override
  Future<List<ApiProviderSummary>> listProviders() =>
      client.provider.listProviders();

  @override
  Future<ApiProviderSummary> saveProvider({
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required String apiKey,
    bool activate = true,
  }) =>
      client.provider.saveProvider(
        providerName: providerName,
        mode: mode,
        baseUrl: baseUrl,
        modelName: modelName,
        apiKey: apiKey,
        activate: activate,
      );

  @override
  Future<ApiProviderSummary> setActiveProvider(int configId) =>
      client.provider.setActiveProvider(configId);

  @override
  Future<bool> deleteProvider(int configId) =>
      client.provider.deleteProvider(configId);
}
