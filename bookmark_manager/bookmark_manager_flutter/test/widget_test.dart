import 'package:bookmark_manager/screens/bookmark_home_screen.dart';
import 'package:bookmark_manager/services/bookmark_repository.dart';
import 'package:bookmark_manager/theme/app_theme.dart';
import 'package:bookmark_manager_client/bookmark_manager_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeBookmarkRepository implements BookmarkRepository {
  final List<Bookmark> _items = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<Bookmark> saveBookmark({
    required String url,
    required String title,
    String collection = 'General',
    List<String> tags = const [],
  }) async {
    final b = Bookmark(
      id: _items.length + 1,
      ownerId: _userId,
      url: url,
      title: title,
      collection: collection,
      tagsCsv: tags.join(','),
      isFavourite: false,
      isDead: false,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _items.add(b);
    return b;
  }

  @override
  Future<List<Bookmark>> listBookmarks({
    String? query,
    bool favouritesOnly = false,
  }) async =>
      List.of(_items);

  @override
  Future<Bookmark> checkLinkNow(int bookmarkId) async =>
      _items.firstWhere((b) => b.id == bookmarkId);

  @override
  Future<bool> deleteBookmark(int bookmarkId) async {
    _items.removeWhere((b) => b.id == bookmarkId);
    return true;
  }
}

void main() {
  testWidgets('Save bookmark and display in list', (tester) async {
    final repo = _FakeBookmarkRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: BookmarkHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'URL (https://...)'),
      'https://serverpod.dev',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Title'),
      'Serverpod Docs',
    );
    await tester.tap(find.text('Save Bookmark'));
    await tester.pumpAndSettle();

    expect(find.text('Serverpod Docs'), findsOneWidget);
  });
}
