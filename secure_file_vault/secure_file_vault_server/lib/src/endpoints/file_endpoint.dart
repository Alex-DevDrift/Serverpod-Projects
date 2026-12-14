import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class FileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _allowedMimeTypes = {
    'application/pdf',
    'text/plain',
    'image/png',
    'image/jpeg',
    'application/zip',
  };
  static const _maxBytes = 5 * 1024 * 1024;

  Future<VaultFile> upload(
    Session session,
    String fileName,
    String mimeType,
    ByteData bytes,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final cleanName = fileName.trim();
    if (cleanName.isEmpty || cleanName.length > 180) {
      throw Exception('Invalid file name.');
    }
    if (!_allowedMimeTypes.contains(mimeType)) {
      throw Exception('Unsupported file type.');
    }
    if (bytes.lengthInBytes <= 0 || bytes.lengthInBytes > _maxBytes) {
      throw Exception('File must be between 1 byte and 5 MB.');
    }

    return VaultFile.db.insertRow(
      session,
      VaultFile(
        ownerId: userId,
        fileName: cleanName,
        mimeType: mimeType,
        sizeBytes: bytes.lengthInBytes,
        bytes: bytes,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<VaultFile>> list(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    return VaultFile.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<bool> delete(Session session, int fileId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final file = await VaultFile.db.findById(session, fileId);
    if (file == null || file.ownerId != userId) {
      throw Exception('File not found.');
    }
    await AccessLog.db.deleteWhere(
      session,
      where: (t) => t.fileId.equals(fileId),
    );
    await ShareLink.db.deleteWhere(
      session,
      where: (t) => t.fileId.equals(fileId),
    );
    await VaultFile.db.deleteRow(session, file);
    return true;
  }
}
