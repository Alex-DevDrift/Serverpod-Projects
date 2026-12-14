import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/community_auth_helper.dart';
import 'community_endpoint.dart';

/// Community reporting, moderation actions, invite rotation, and audit log.
class ModerationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<Report> reportTarget(
    Session session,
    int communityId,
    String targetType,
    String targetId,
    String reason,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    await CommunityAuthHelper.requireActiveMember(session, communityId, userId);
    if (targetType != 'listing' && targetType != 'user') {
      throw Exception('Invalid report target type.');
    }
    final cleanReason = reason.trim();
    if (cleanReason.isEmpty || cleanReason.length > 500) {
      throw Exception('Reason must be between 1 and 500 characters.');
    }

    return Report.db.insertRow(
      session,
      Report(
        communityId: communityId,
        reporterId: userId,
        targetType: targetType,
        targetId: targetId,
        reason: cleanReason,
        status: 'open',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Report>> getOpenReports(
    Session session,
    int communityId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    await CommunityAuthHelper.requireModeratorOrAdmin(
      session,
      communityId,
      userId,
    );
    return Report.db.find(
      session,
      where: (t) =>
          t.communityId.equals(communityId) & t.status.equals('open'),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<List<CommunityMember>> getPendingMembers(
    Session session,
    int communityId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    await CommunityAuthHelper.requireModeratorOrAdmin(
      session,
      communityId,
      userId,
    );
    return CommunityMember.db.find(
      session,
      where: (t) =>
          t.communityId.equals(communityId) & t.status.equals('pending'),
      orderBy: (t) => t.joinedAt,
    );
  }

  Future<CommunityMember> approveMember(
    Session session,
    int communityId,
    String targetUserId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    await CommunityAuthHelper.requireModeratorOrAdmin(
      session,
      communityId,
      userId,
    );
    final member = await CommunityMember.db.findFirstRow(
      session,
      where: (t) =>
          t.communityId.equals(communityId) & t.userId.equals(targetUserId),
    );
    if (member == null) {
      throw Exception('Member not found.');
    }
    member.status = 'active';
    final updated = await CommunityMember.db.updateRow(session, member);
    await ModerationAction.db.insertRow(
      session,
      ModerationAction(
        communityId: communityId,
        moderatorId: userId,
        action: 'approveMember',
        targetId: targetUserId,
        reason: 'Approved join request',
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return updated;
  }

  Future<Listing> removeListing(
    Session session,
    int listingId,
    String reason,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null) {
      throw Exception('Listing not found.');
    }
    await CommunityAuthHelper.requireModeratorOrAdmin(
      session,
      listing.communityId,
      userId,
    );

    final now = DateTime.now().toUtc();
    listing.status = 'removed';
    listing.updatedAt = now;
    final updated = await Listing.db.updateRow(session, listing);

    await ModerationAction.db.insertRow(
      session,
      ModerationAction(
        communityId: listing.communityId,
        moderatorId: userId,
        action: 'removeListing',
        targetId: '$listingId',
        reason: reason.trim().isEmpty ? 'Removed by moderator' : reason.trim(),
        createdAt: now,
      ),
    );
    return updated;
  }

  Future<Listing> restoreListing(
    Session session,
    int listingId,
    String reason,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null) {
      throw Exception('Listing not found.');
    }
    await CommunityAuthHelper.requireModeratorOrAdmin(
      session,
      listing.communityId,
      userId,
    );

    final now = DateTime.now().toUtc();
    listing.status = 'active';
    listing.updatedAt = now;
    final updated = await Listing.db.updateRow(session, listing);

    await ModerationAction.db.insertRow(
      session,
      ModerationAction(
        communityId: listing.communityId,
        moderatorId: userId,
        action: 'restoreListing',
        targetId: '$listingId',
        reason: reason.trim().isEmpty ? 'Restored by moderator' : reason.trim(),
        createdAt: now,
      ),
    );
    return updated;
  }

  Future<CommunityMember> suspendMember(
    Session session,
    int communityId,
    String targetUserId,
    String reason,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    await CommunityAuthHelper.requireModeratorOrAdmin(
      session,
      communityId,
      userId,
    );
    final member = await CommunityMember.db.findFirstRow(
      session,
      where: (t) =>
          t.communityId.equals(communityId) & t.userId.equals(targetUserId),
    );
    if (member == null) {
      throw Exception('Member not found.');
    }
    if (member.role == 'admin') {
      throw Exception('Cannot suspend an admin.');
    }
    member.status = 'suspended';
    final updated = await CommunityMember.db.updateRow(session, member);

    await ModerationAction.db.insertRow(
      session,
      ModerationAction(
        communityId: communityId,
        moderatorId: userId,
        action: 'suspendMember',
        targetId: targetUserId,
        reason: reason.trim().isEmpty ? 'Suspended by moderator' : reason.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return updated;
  }

  Future<Community> rotateInviteCode(
    Session session,
    int communityId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    await CommunityAuthHelper.requireModeratorOrAdmin(
      session,
      communityId,
      userId,
    );
    final community = await CommunityAuthHelper.requireCommunity(
      session,
      communityId,
    );
    community.inviteCode = CommunityEndpoint.generateInviteCode();
    final updated = await Community.db.updateRow(session, community);

    await ModerationAction.db.insertRow(
      session,
      ModerationAction(
        communityId: communityId,
        moderatorId: userId,
        action: 'rotateInviteCode',
        targetId: '$communityId',
        reason: 'Rotated community invite code',
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return updated;
  }

  Future<List<ModerationAction>> getAuditLog(
    Session session,
    int communityId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    await CommunityAuthHelper.requireModeratorOrAdmin(
      session,
      communityId,
      userId,
    );
    return ModerationAction.db.find(
      session,
      where: (t) => t.communityId.equals(communityId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }
}
