import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Marks a room booking reminder as delivered once.
class RoomReminderCall extends FutureCall<RoomBooking> {
  @override
  Future<void> invoke(Session session, RoomBooking? object) async {
    if (object?.id == null) return;
    final b = await RoomBooking.db.findById(session, object!.id!);
    if (b == null || b.status != 'approved' || b.reminderSentAt != null) return;

    await RoomBooking.db.updateRow(
      session,
      b.copyWith(reminderSentAt: DateTime.now().toUtc()),
    );
  }
}
