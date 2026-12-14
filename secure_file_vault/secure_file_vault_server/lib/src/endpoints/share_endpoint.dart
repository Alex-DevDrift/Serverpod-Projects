import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class ShareEndpoint extends Endpoint {
  static const _allowedExpiryHours = {1, 24, 168};

  static String hashToken(String rawToken) {
    return sha256.convert(utf8.encode(rawToken)).toString();
  }

  static String _generateRawToken() {
    final rand = Random.secure();
    final bytes = List<int>.generate(32, (_) => rand.nextInt(256));
    return base64UrlEncode(bytes).replaceAll('=', '');
  }

  static Future<VaultFile?> resolveTokenAndLog(
    Session session,
    String rawToken, {
    String accessorLabel = 'Link Holder',
  }) async {
    final cleanToken = rawToken.trim();
    if (cleanToken.isEmpty) return null;

    final tokenHash = hashToken(cleanToken);
    final link = await ShareLink.db.findFirstRow(
      session,
      where: (t) => t.tokenHash.equals(tokenHash),
    );
    if (link == null || link.revokedAt != null) {
      return null;
    }
    final now = DateTime.now().toUtc();
    if (!link.expiresAt.isAfter(now)) {
      return null;
    }

    final file = await VaultFile.db.findById(session, link.fileId);
    if (file == null) return null;

    await AccessLog.db.insertRow(
      session,
      AccessLog(
        fileId: file.id!,
        shareLinkId: link.id!,
        accessorLabel: accessorLabel,
        accessedAt: now,
      ),
    );
    return file;
  }

  Future<CreatedShareLink> create(
    Session session,
    int fileId,
    int expiryHours,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    if (!_allowedExpiryHours.contains(expiryHours)) {
      throw Exception('Expiry must be 1, 24, or 168 hours.');
    }
    final file = await VaultFile.db.findById(session, fileId);
    if (file == null || file.ownerId != userId) {
      throw Exception('File not found.');
    }

    final rawToken = _generateRawToken();
    final now = DateTime.now().toUtc();
    final link = await ShareLink.db.insertRow(
      session,
      ShareLink(
        fileId: fileId,
        ownerId: userId,
        tokenHash: hashToken(rawToken),
        expiresAt: now.add(Duration(hours: expiryHours)),
        revokedAt: null,
        createdAt: now,
      ),
    );

    await session.serverpod.futureCalls
        .callAtTime(link.expiresAt, identifier: 'vault_cleanup_${link.id}')
        .vaultCleanupCall
        .invoke(VaultCleanupPayload(shareLinkId: link.id!));

    return CreatedShareLink(shareLink: link, rawToken: rawToken);
  }

  Future<ShareLink> revoke(Session session, int shareLinkId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final link = await ShareLink.db.findById(session, shareLinkId);
    if (link == null || link.ownerId != userId) {
      throw Exception('Share link not found.');
    }
    link.revokedAt = DateTime.now().toUtc();
    return ShareLink.db.updateRow(session, link);
  }

  Future<List<ShareLink>> listForFile(Session session, int fileId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final file = await VaultFile.db.findById(session, fileId);
    if (file == null || file.ownerId != userId) {
      throw Exception('File not found.');
    }
    return ShareLink.db.find(
      session,
      where: (t) => t.fileId.equals(fileId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<List<AccessLog>> audit(Session session, int fileId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final file = await VaultFile.db.findById(session, fileId);
    if (file == null || file.ownerId != userId) {
      throw Exception('File not found.');
    }
    return AccessLog.db.find(
      session,
      where: (t) => t.fileId.equals(fileId),
      orderByList: (t) => [t.accessedAt.desc()],
    );
  }

  Future<VaultFile> downloadByToken(Session session, String rawToken) async {
    final file = await resolveTokenAndLog(
      session,
      rawToken,
      accessorLabel: 'Client Download',
    );
    if (file == null) {
      throw Exception('Invalid, expired, or revoked share link.');
    }
    return file;
  }
}
