import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Expires unchecked-in bookings after the no-show grace period.
class NoShowExpiryCall extends FutureCall<Booking> {
  @override
  Future<void> invoke(Session session, Booking? object) async {
    if (object?.id == null) return;
    final b = await Booking.db.findById(session, object!.id!);
    if (b == null || b.status != 'booked' || b.checkedInAt != null) return;

    await Booking.db.updateRow(
      session,
      b.copyWith(status: 'expired'),
    );
  }
}
