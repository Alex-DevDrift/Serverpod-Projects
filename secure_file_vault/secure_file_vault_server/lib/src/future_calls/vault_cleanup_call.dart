import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class VaultCleanupCall extends FutureCall<VaultCleanupPayload> {
  @override
  Future<void> invoke(Session session, VaultCleanupPayload? object) async {
    if (object == null) return;
    final link = await ShareLink.db.findById(session, object.shareLinkId);
    if (link == null || link.revokedAt != null) return;
    final now = DateTime.now().toUtc();
    if (!link.expiresAt.isAfter(now)) {
      link.revokedAt = now;
      await ShareLink.db.updateRow(session, link);
    }
  }
}
