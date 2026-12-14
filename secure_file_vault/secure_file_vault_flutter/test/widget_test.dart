import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:secure_file_vault/screens/vault_home_screen.dart';
import 'package:secure_file_vault/services/vault_repository.dart';
import 'package:secure_file_vault/theme/app_theme.dart';
import 'package:secure_file_vault_client/secure_file_vault_client.dart';

class FakeVaultRepository implements VaultRepository {
  final List<VaultFile> _files = [
    VaultFile(
      id: 1,
      ownerId: 'u1',
      fileName: 'report.pdf',
      mimeType: 'application/pdf',
      sizeBytes: 1024,
      bytes: ByteData(4),
      createdAt: DateTime.utc(2026, 1, 1),
    ),
  ];

  @override
  Future<void> signOut() async {}
  @override
  Future<List<VaultFile>> listFiles() async => _files;
  @override
  Future<VaultFile> uploadFile(String fileName, String mimeType, ByteData bytes) async =>
      _files.first;
  @override
  Future<bool> deleteFile(int fileId) async => true;
  @override
  Future<CreatedShareLink> createShareLink(int fileId, int expiryHours) async =>
      CreatedShareLink(
        shareLink: ShareLink(
          id: 1,
          fileId: fileId,
          ownerId: 'u1',
          tokenHash: 'hash',
          expiresAt: DateTime.utc(2026, 12, 20),
          createdAt: DateTime.utc(2026, 12, 14),
        ),
        rawToken: 'tok123',
      );
  @override
  Future<ShareLink> revokeShareLink(int shareLinkId) async => throw UnimplementedError();
  @override
  Future<List<ShareLink>> listShareLinks(int fileId) async => [];
  @override
  Future<List<AccessLog>> auditLogs(int fileId) async => [];
}

void main() {
  testWidgets('Open file and create expiring share link', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: VaultHomeScreen(repository: FakeVaultRepository()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('report.pdf'), findsOneWidget);
    await tester.tap(find.text('report.pdf'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Create Share Link'));
    await tester.pumpAndSettle();

    expect(find.text('Share path: /share/tok123'), findsOneWidget);
  });
}
