import 'dart:typed_data';

import 'package:secure_file_vault_server/src/future_calls/vault_cleanup_call.dart';
import 'package:secure_file_vault_server/src/generated/protocol.dart';
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given File and Share endpoints', (sessionBuilder, endpoints) {
    final owner = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('owner-101', {}),
    );
    final attacker = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('att-999', {}),
    );

    test('hashed share token, download audit log, revoke, expiry, and isolation', () async {
      final uploaded = await endpoints.file.upload(
        owner,
        'notes.txt',
        'text/plain',
        ByteData.sublistView(Uint8List.fromList('Hello Vault'.codeUnits)),
      );

      // Attacker cannot list, delete, share, or audit owner's file by ID.
      expect(await endpoints.file.list(attacker), isEmpty);
      await expectLater(
        endpoints.file.delete(attacker, uploaded.id!),
        throwsException,
      );
      await expectLater(
        endpoints.share.create(attacker, uploaded.id!, 1),
        throwsException,
      );
      await expectLater(
        endpoints.share.audit(attacker, uploaded.id!),
        throwsException,
      );

      // Create share link (1 hour). Server stores hash, not raw token.
      final created = await endpoints.share.create(owner, uploaded.id!, 1);
      expect(created.shareLink.tokenHash, isNot(created.rawToken));
      expect(created.shareLink.tokenHash.length, 64);

      // Wrong token fails.
      await expectLater(
        endpoints.share.downloadByToken(sessionBuilder, 'invalid-token-guess'),
        throwsException,
      );

      // Valid token downloads file and logs access.
      final downloaded = await endpoints.share.downloadByToken(
        sessionBuilder,
        created.rawToken,
      );
      expect(downloaded.fileName, 'notes.txt');

      final logs = await endpoints.share.audit(owner, uploaded.id!);
      expect(logs.length, 1);
      expect(logs.first.shareLinkId, created.shareLink.id);

      // Revoked link cannot download.
      await endpoints.share.revoke(owner, created.shareLink.id!);
      await expectLater(
        endpoints.share.downloadByToken(sessionBuilder, created.rawToken),
        throwsException,
      );

      // Expired link cannot download.
      final second = await endpoints.share.create(owner, uploaded.id!, 24);
      final session = owner.build();
      try {
        second.shareLink.expiresAt =
            DateTime.now().toUtc().subtract(const Duration(minutes: 1));
        await ShareLink.db.updateRow(session, second.shareLink);
        await VaultCleanupCall().invoke(
          session,
          VaultCleanupPayload(shareLinkId: second.shareLink.id!),
        );
      } finally {
        await session.close();
      }
      await expectLater(
        endpoints.share.downloadByToken(sessionBuilder, second.rawToken),
        throwsException,
      );
    });
  });
}
