import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class ExpireJobCall extends FutureCall<ExpireJobPayload> {
  @override
  Future<void> invoke(Session session, ExpireJobPayload? object) async {
    if (object == null) return;
    final post = await JobPost.db.findById(session, object.jobPostId);
    if (post == null) return;
    if (post.status == 'approved' && !post.deadline.isAfter(DateTime.now().toUtc())) {
      post.status = 'expired';
      await JobPost.db.updateRow(session, post);
    }
  }
}
