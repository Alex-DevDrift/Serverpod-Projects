import 'dart:typed_data';

import 'package:secure_file_vault_client/secure_file_vault_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class VaultRepository {
  Future<void> signOut();
  Future<List<VaultFile>> listFiles();
  Future<VaultFile> uploadFile(String fileName, String mimeType, ByteData bytes);
  Future<bool> deleteFile(int fileId);
  Future<CreatedShareLink> createShareLink(int fileId, int expiryHours);
  Future<ShareLink> revokeShareLink(int shareLinkId);
  Future<List<ShareLink>> listShareLinks(int fileId);
  Future<List<AccessLog>> auditLogs(int fileId);
}

class ServerpodVaultRepository implements VaultRepository {
  final Client client;
  ServerpodVaultRepository(this.client);

  @override
  Future<void> signOut() => client.auth.signOutDevice();
  @override
  Future<List<VaultFile>> listFiles() => client.file.list();
  @override
  Future<VaultFile> uploadFile(String fileName, String mimeType, ByteData bytes) =>
      client.file.upload(fileName, mimeType, bytes);
  @override
  Future<bool> deleteFile(int fileId) => client.file.delete(fileId);
  @override
  Future<CreatedShareLink> createShareLink(int fileId, int expiryHours) =>
      client.share.create(fileId, expiryHours);
  @override
  Future<ShareLink> revokeShareLink(int shareLinkId) =>
      client.share.revoke(shareLinkId);
  @override
  Future<List<ShareLink>> listShareLinks(int fileId) =>
      client.share.listForFile(fileId);
  @override
  Future<List<AccessLog>> auditLogs(int fileId) => client.share.audit(fileId);
}
