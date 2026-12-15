import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Marks an unpaid sent invoice as overdue once its due date passes.
class OverdueInvoiceCall extends FutureCall<Invoice> {
  @override
  Future<void> invoke(Session session, Invoice? object) async {
    if (object?.id == null) return;
    final inv = await Invoice.db.findById(session, object!.id!);
    if (inv == null) return;
    if (inv.status == 'sent' && DateTime.now().toUtc().isAfter(inv.dueAt)) {
      await Invoice.db.updateRow(
        session,
        inv.copyWith(status: 'overdue', updatedAt: DateTime.now().toUtc()),
      );
    }
  }
}
