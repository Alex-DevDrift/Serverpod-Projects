import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class ModerationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<void> _requireModerator(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final role = await ProfileEndpoint.getRole(session, userId);
    if (role != 'moderator') {
      throw Exception('Moderator role required.');
    }
  }

  Future<List<JobPost>> pendingPosts(Session session) async {
    await _requireModerator(session);
    return JobPost.db.find(
      session,
      where: (t) => t.status.equals('pending'),
      orderBy: (t) => t.createdAt,
    );
  }

  Future<JobPost> approvePost(Session session, int jobPostId) async {
    await _requireModerator(session);
    final post = await JobPost.db.findById(session, jobPostId);
    if (post == null) throw Exception('Job post not found.');
    post.status = 'approved';
    return JobPost.db.updateRow(session, post);
  }

  Future<JobPost> rejectPost(Session session, int jobPostId) async {
    await _requireModerator(session);
    final post = await JobPost.db.findById(session, jobPostId);
    if (post == null) throw Exception('Job post not found.');
    post.status = 'rejected';
    return JobPost.db.updateRow(session, post);
  }
}
