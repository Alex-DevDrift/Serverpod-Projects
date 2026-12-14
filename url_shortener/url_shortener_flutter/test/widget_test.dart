import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_shortener/screens/links_home_screen.dart';
import 'package:url_shortener/services/links_repository.dart';
import 'package:url_shortener/theme/app_theme.dart';
import 'package:url_shortener_client/url_shortener_client.dart';

class FakeLinksRepository implements LinksRepository {
  final List<ShortLink> _links = [];

  @override
  Future<void> signOut() async {}
  @override
  Future<List<ShortLink>> listLinks() async => _links;
  @override
  Future<ShortLink> createLink(String targetUrl, {String? customSlug}) async {
    final link = ShortLink(
      id: 1,
      slug: customSlug ?? 'abc1234',
      targetUrl: targetUrl,
      ownerId: 'u1',
      isActive: true,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _links.add(link);
    return link;
  }

  @override
  Future<LinkStats> getStats(int linkId) async => LinkStats(
        link: _links.first,
        totalClicks: 3,
        dailyCounts: [DailyClickCount(dateYmd: '2026-12-14', count: 3)],
      );

  @override
  Future<ShortLink> disableLink(int linkId) async => _links.first;
}

void main() {
  testWidgets('Create short link and view daily click stats', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: LinksHomeScreen(repository: FakeLinksRepository()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Target URL (https://...)'),
      'https://serverpod.dev',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Custom Slug (optional)'),
      'sp-home',
    );
    await tester.tap(find.text('Shorten URL'));
    await tester.pumpAndSettle();

    expect(find.text('/r/sp-home'), findsOneWidget);
    await tester.tap(find.text('/r/sp-home'));
    await tester.pumpAndSettle();

    expect(find.text('Total Clicks: 3'), findsOneWidget);
  });
}
