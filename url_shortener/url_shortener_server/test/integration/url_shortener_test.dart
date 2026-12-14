import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Link endpoint', (sessionBuilder, endpoints) {
    final userA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('user-101', {}),
    );
    final userB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('user-102', {}),
    );

    test('unsafe schemes and private/localhost URLs are rejected', () async {
      for (final bad in [
        'javascript:alert(1)',
        'data:text/html,hi',
        'http://localhost:8080/admin',
        'http://127.0.0.1/secret',
        'http://192.168.1.1/router',
      ]) {
        await expectLater(
          endpoints.link.create(userA, bad),
          throwsException,
        );
      }
    });

    test('create, resolve, click counting, stats, and disable work', () async {
      final link = await endpoints.link.create(
        userA,
        'https://serverpod.dev/docs',
        customSlug: 'sp-docs',
      );
      expect(link.slug, 'sp-docs');

      // Visit twice -> counts exactly 2 clicks.
      final url1 = await endpoints.link.openLink(sessionBuilder, 'sp-docs');
      final url2 = await endpoints.link.openLink(sessionBuilder, 'sp-docs');
      expect(url1, 'https://serverpod.dev/docs');
      expect(url2, 'https://serverpod.dev/docs');

      final stats = await endpoints.link.stats(userA, link.id!);
      expect(stats.totalClicks, 2);
      expect(stats.dailyCounts.length, 1);
      expect(stats.dailyCounts.first.count, 2);

      // User B cannot view stats or disable User A's link.
      await expectLater(
        endpoints.link.stats(userB, link.id!),
        throwsException,
      );
      await expectLater(
        endpoints.link.disable(userB, link.id!),
        throwsException,
      );

      // Disable stops redirecting.
      await endpoints.link.disable(userA, link.id!);
      final afterDisable = await endpoints.link.openLink(
        sessionBuilder,
        'sp-docs',
      );
      expect(afterDisable, isNull);
    });

    test('rate limit rejects more than 10 links per minute', () async {
      for (var i = 0; i < 10; i++) {
        await endpoints.link.create(userB, 'https://example.com/$i');
      }
      await expectLater(
        endpoints.link.create(userB, 'https://example.com/11'),
        throwsException,
      );
    });
  });
}
