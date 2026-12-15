import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class ModerationEndpoint extends Endpoint {
  Future<ForumMember> ensureMember(Session session) async {
    final userId = requireAuthUserId(session);
    final existing = await ForumMember.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (existing != null) return existing;

    final anyMembers = await ForumMember.db.count(session);
    return ForumMember.db.insertRow(
      session,
      ForumMember(
        authUserId: userId,
        role: anyMembers == 0 ? 'moderator' : 'member',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<void> _requireModerator(Session session, UuidValue userId) async {
    final member = await ForumMember.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (member == null || member.role != 'moderator') {
      throw Exception('Moderator permission required.');
    }
  }

  Future<Report> reportContent(
    Session session, {
    required String targetType,
    required int targetId,
    required String reason,
  }) async {
    final userId = requireAuthUserId(session);
    if (targetType != 'post' && targetType != 'answer') {
      throw ArgumentError('targetType must be "post" or "answer".');
    }
    final cleanReason = reason.trim();
    if (cleanReason.isEmpty || cleanReason.length > 300) {
      throw ArgumentError('Reason must be 1 to 300 characters.');
    }
    return Report.db.insertRow(
      session,
      Report(
        targetType: targetType,
        targetId: targetId,
        reporterId: userId,
        reason: cleanReason,
        status: 'open',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Report>> listOpenReports(Session session) async {
    final userId = requireAuthUserId(session);
    await _requireModerator(session, userId);
    return Report.db.find(
      session,
      where: (t) => t.status.equals('open'),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<Post> removePost(Session session, int postId) async {
    final userId = requireAuthUserId(session);
    await _requireModerator(session, userId);
    final post = await Post.db.findById(session, postId);
    if (post == null) throw Exception('Post not found.');
    return Post.db.updateRow(
      session,
      post.copyWith(isRemoved: true, updatedAt: DateTime.now().toUtc()),
    );
  }

  Future<Report> resolveReport(
    Session session, {
    required int reportId,
    required String status,
  }) async {
    final userId = requireAuthUserId(session);
    await _requireModerator(session, userId);
    if (status != 'resolved' && status != 'dismissed') {
      throw ArgumentError('Status must be "resolved" or "dismissed".');
    }
    final report = await Report.db.findById(session, reportId);
    if (report == null) throw Exception('Report not found.');
    return Report.db.updateRow(
      session,
      report.copyWith(status: status),
    );
  }
}
