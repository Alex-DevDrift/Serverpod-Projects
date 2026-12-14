import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Marks a listing as expired after its 30-day window if not renewed.
class ExpireListingCall extends FutureCall<ExpireListingPayload> {
  static const callName = 'expireListing';

  @override
  Future<void> invoke(Session session, ExpireListingPayload? object) async {
    if (object == null) return;
    final listing = await Listing.db.findById(session, object.listingId);
    if (listing == null) return;
    final now = DateTime.now().toUtc();
    if (listing.status == 'active' && !listing.expiresAt.isAfter(now)) {
      listing.status = 'expired';
      listing.updatedAt = now;
      await Listing.db.updateRow(session, listing);
    }
  }
}
