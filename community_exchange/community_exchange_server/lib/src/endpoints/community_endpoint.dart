import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/community_auth_helper.dart';

/// Creates, joins, and lists communities with server-enforced membership.
class CommunityEndpoint extends Endpoint {
  static String generateInviteCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random.secure();
    return List.generate(8, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  Future<Community> createCommunity(
    Session session,
    String name,
    String description,
    String mode,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 100) {
      throw Exception('Community name must be 1 to 100 characters.');
    }
    if (!CommunityAuthHelper.allowedModes.contains(mode)) {
      throw Exception('Invalid community mode.');
    }

    final now = DateTime.now().toUtc();
    final community = await Community.db.insertRow(
      session,
      Community(
        name: cleanName,
        description: description.trim(),
        mode: mode,
        inviteCode: generateInviteCode(),
        createdByUserId: userId,
        createdAt: now,
      ),
    );

    await CommunityMember.db.insertRow(
      session,
      CommunityMember(
        communityId: community.id!,
        userId: userId,
        role: 'admin',
        status: 'active',
        joinedAt: now,
      ),
    );

    return community;
  }

  Future<CommunityMember> joinByInviteCode(
    Session session,
    String inviteCode,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final code = inviteCode.trim().toUpperCase();
    final community = await Community.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(code),
    );
    if (community == null) {
      throw Exception('Invalid invite code.');
    }

    final existing = await CommunityMember.db.findFirstRow(
      session,
      where: (t) =>
          t.communityId.equals(community.id!) & t.userId.equals(userId),
    );
    if (existing != null) {
      if (existing.status == 'suspended') {
        throw Exception('Your membership in this community is suspended.');
      }
      return existing;
    }

    final status = community.mode == 'approval' ? 'pending' : 'active';
    return CommunityMember.db.insertRow(
      session,
      CommunityMember(
        communityId: community.id!,
        userId: userId,
        role: 'member',
        status: status,
        joinedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Community>> myCommunities(Session session) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final memberships = await CommunityMember.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.status.equals('active'),
    );
    if (memberships.isEmpty) return [];
    final ids = memberships.map((m) => m.communityId).toSet();
    return Community.db.find(
      session,
      where: (t) => t.id.inSet(ids),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<List<Community>> listPublicCommunities(Session session) async {
    return Community.db.find(
      session,
      where: (t) => t.mode.equals('public'),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<CommunityMember?> getMyMembership(
    Session session,
    int communityId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    return CommunityMember.db.findFirstRow(
      session,
      where: (t) =>
          t.communityId.equals(communityId) & t.userId.equals(userId),
    );
  }
}
