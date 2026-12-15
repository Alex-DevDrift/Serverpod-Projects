import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Marks unused visitor passes as expired after their validity window ends.
class PassExpiryCall extends FutureCall<VisitorPass> {
  @override
  Future<void> invoke(Session session, VisitorPass? object) async {
    if (object?.id == null) return;
    final p = await VisitorPass.db.findById(session, object!.id!);
    if (p == null || p.status != 'active') return;
    if (DateTime.now().toUtc().isAfter(p.expiresAt)) {
      await VisitorPass.db.updateRow(session, p.copyWith(status: 'expired'));
    }
  }
}
