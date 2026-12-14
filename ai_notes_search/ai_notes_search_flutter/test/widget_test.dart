import 'dart:typed_data';

import 'package:ai_notes_search_client/ai_notes_search_client.dart';
import 'package:ai_notes_search/data/notes_repository.dart';
import 'package:ai_notes_search/screens/notes_home_screen.dart';
import 'package:ai_notes_search/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeNotesRepository implements NotesRepository {
  final List<NoteDocument> _docs = [];
  final List<QuestionLog> _logs = [];
  final List<ApiProviderSummary> _providers = [];
  int _nextId = 1;

  @override
  Future<UserProfile> getOrCreateProfile() async {
    return UserProfile(
      id: 1,
      authUserId: UuidValue.fromString('11111111-1111-1111-1111-111111111111'),
      displayName: 'Student Member 104',
      createdAt: DateTime.utc(2026, 1, 1),
    );
  }

  @override
  Future<List<NoteDocument>> listNotes() async => List.of(_docs);

  @override
  Future<NoteDocument> uploadNote({
    required String title,
    required String rawText,
  }) async {
    final now = DateTime.utc(2026, 1, 1);
    final doc = NoteDocument(
      id: _nextId++,
      ownerId: UuidValue.fromString('11111111-1111-1111-1111-111111111111'),
      title: title,
      sourceType: 'text',
      rawText: rawText,
      chunkCount: 1,
      createdAt: now,
      updatedAt: now,
    );
    _docs.add(doc);
    return doc;
  }

  @override
  Future<NoteDocument> uploadPdfNote({
    required String title,
    required ByteData pdfBytes,
  }) {
    return uploadNote(title: title, rawText: 'Extracted PDF text');
  }

  @override
  Future<bool> deleteNote(int documentId) async {
    _docs.removeWhere((d) => d.id == documentId);
    return true;
  }

  @override
  Future<AskResult> ask(String question) async {
    final hits = _docs
        .where((d) => d.rawText.toLowerCase().contains('btree') ||
            d.rawText.toLowerCase().contains('index'))
        .map(
          (d) => SearchHit(
            documentId: d.id!,
            documentTitle: d.title,
            chunkId: d.id!,
            chunkIndex: 0,
            content: d.rawText,
            score: 0.92,
            matchedTerms: const ['index'],
          ),
        )
        .toList();
    final now = DateTime.utc(2026, 1, 1);
    final summary = hits.isEmpty
        ? 'No matching chunks found.'
        : 'Found ${hits.length} matching chunk(s) in "${hits.first.documentTitle}".';
    _logs.add(
      QuestionLog(
        id: _logs.length + 1,
        ownerId: UuidValue.fromString('11111111-1111-1111-1111-111111111111'),
        question: question,
        answerSummary: summary,
        citedChunkIdsJson: '[1]',
        createdAt: now,
      ),
    );
    return AskResult(
      question: question,
      answerSummary: summary,
      mode: 'local_semantic_search',
      hits: hits,
      loggedAt: now,
    );
  }

  @override
  Future<List<QuestionLog>> history() async => List.of(_logs);

  @override
  Future<List<ApiProviderSummary>> listProviders() async => List.of(_providers);

  @override
  Future<ApiProviderSummary> saveProvider({
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required String apiKey,
    bool activate = true,
  }) async {
    final masked = apiKey.isEmpty
        ? ''
        : '${apiKey.substring(0, 3)}...${apiKey.substring(apiKey.length - 4)}';
    final item = ApiProviderSummary(
      id: _providers.length + 1,
      providerName: providerName,
      mode: mode,
      baseUrl: baseUrl,
      modelName: modelName,
      hasApiKey: apiKey.isNotEmpty,
      maskedApiKey: masked,
      isActive: activate,
      updatedAt: DateTime.utc(2026, 1, 1),
    );
    _providers.add(item);
    return item;
  }

  @override
  Future<ApiProviderSummary> setActiveProvider(int configId) async {
    return _providers.firstWhere((p) => p.id == configId);
  }

  @override
  Future<bool> deleteProvider(int configId) async {
    _providers.removeWhere((p) => p.id == configId);
    return true;
  }
}

void main() {
  testWidgets('Upload note and ask question with cited source chunk', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 960);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final repo = _FakeNotesRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: NotesHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No notes uploaded yet'), findsOneWidget);

    await tester.tap(find.text('Upload First Note'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Note title'),
      'Database Index Notes',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Note content'),
      'A B-tree index speeds up range queries in Postgres.',
    );
    await tester.tap(find.text('Save & Index Note'));
    await tester.pumpAndSettle();

    expect(find.text('Database Index Notes'), findsOneWidget);

    await tester.tap(find.text('Ask'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Your question'),
      'How does an index help?',
    );
    await tester.tap(find.text('Search Notes'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Database Index Notes (Chunk #1)'),
      findsOneWidget,
    );

    await tester.tap(find.text('Providers'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('External'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'API key'),
      'sk-test-1234567890',
    );
    await tester.ensureVisible(find.text('Save & Activate Provider'));
    await tester.tap(find.text('Save & Activate Provider'));
    await tester.pumpAndSettle();

    expect(find.textContaining('sk-...7890'), findsOneWidget);
  });
}
