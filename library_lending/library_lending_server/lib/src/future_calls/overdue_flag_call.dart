import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class OverdueFlagCall extends FutureCall<OverdueFlagPayload> {
  @override
  Future<void> invoke(Session session, OverdueFlagPayload? object) async {
    if (object == null) return;
    final loan = await Loan.db.findById(session, object.loanId);
    if (loan == null || loan.returnedAt != null) return;
    final now = DateTime.now().toUtc();
    if (!loan.dueAt.isAfter(now)) {
      loan.isOverdue = true;
      await Loan.db.updateRow(session, loan);
    }
  }
}
