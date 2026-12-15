import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snippet_vault/screens/snippet_home_screen.dart';
import 'package:snippet_vault/services/snippet_repository.dart';
import 'package:snippet_vault/theme/app_theme.dart';
import 'package:snippet_vault_client/snippet_vault_client.dart';

class _FakeSnippetRepository implements SnippetRepository {
  final List<Snippet> _snippets = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<Snippet> createSnippet({
    required String title,
    required String language,
    required String code,
    required List<String> tags,
  }) async {
    final s = Snippet(
      id: _snippets.length + 1,
      ownerId: _userId,
      title: title,
      language: language,
      code: code,
      tagsCsv: tags.join(','),
      isFavourite: false,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );
    _snippets.add(s);
    return s;
  }

  @override
  Future<List<Snippet>> listSnippets({
    String? query,
    bool favouritesOnly = false,
  }) async =>
      List.of(_snippets);

  @override
  Future<Snippet> toggleFavourite(int snippetId) async =>
      _snippets.firstWhere((s) => s.id == snippetId);
}

void main() {
  testWidgets('Save code snippet and display in vault', (tester) async {
    final repo = _FakeSnippetRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: SnippetHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Title'),
      'Hello Dart',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Code'),
      'void main() {}',
    );
    await tester.tap(find.text('Save Snippet'));
    await tester.pumpAndSettle();

    expect(find.text('Hello Dart (dart)'), findsOneWidget);
  });
}
