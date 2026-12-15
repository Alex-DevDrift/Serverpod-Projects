import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given SnippetEndpoint', (sessionBuilder, endpoints) {
    final userAId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final userBId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final sessionA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userAId.toString(),
        <Scope>{},
      ),
    );
    final sessionB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userBId.toString(),
        <Scope>{},
      ),
    );

    test('search by title/tag/code, unshare kills link, owner-only edits', () async {
      final s = await endpoints.snippet.createSnippet(
        sessionA,
        title: 'Postgres Advisory Lock',
        language: 'sql',
        code: 'SELECT pg_advisory_xact_lock(42);',
        tags: ['postgres', 'locking'],
      );

      expect(
        (await endpoints.snippet.listSnippets(sessionA, query: 'locking')).length,
        1,
      );
      expect(
        (await endpoints.snippet.listSnippets(sessionA, query: 'pg_advisory')).length,
        1,
      );

      // User B cannot edit or see User A's snippet.
      await expectLater(
        endpoints.snippet.updateSnippet(
          sessionB,
          snippetId: s.id!,
          title: 'Hacked',
          code: 'nope',
        ),
        throwsException,
      );

      final token = await endpoints.snippet.shareSnippet(sessionA, s.id!);
      final shared = await endpoints.snippet.getSharedSnippet(
        sessionBuilder,
        token,
      );
      expect(shared?.title, 'Postgres Advisory Lock');

      await endpoints.snippet.unshareSnippet(sessionA, s.id!);
      final afterUnshare = await endpoints.snippet.getSharedSnippet(
        sessionBuilder,
        token,
      );
      expect(afterUnshare, isNull);
    });
  });
}
