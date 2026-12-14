import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Shared server-side authorization helpers for community_exchange.
class CommunityAuthHelper {
  static const allowedModes = {'private', 'approval', 'public'};
  static const allowedTypes = {'sell', 'free', 'wanted', 'lost', 'found'};
  static const allowedCategories = {
    'Books',
    'Electronics',
    'Furniture',
    'Stationery',
    'Clothing',
    'Sports',
    'Tickets',
    'Other',
  };
  static const allowedZones = {
    'Library',
    'Hostel Block',
    'Main Gate',
    'Canteen',
    'Office Floor',
  };
  static const allowedPhotoMimeTypes = {
    'image/jpeg',
    'image/png',
    'image/webp',
  };
  static const int maxPhotoBytes = 2 * 1024 * 1024; // 2 MB

  static String requireUserId(Session session) {
    final userId = session.authenticated?.userIdentifier;
    if (userId == null || userId.isEmpty) {
      throw Exception('Authentication required.');
    }
    return userId;
  }

  static Future<Community> requireCommunity(
    Session session,
    int communityId,
  ) async {
    final community = await Community.db.findById(session, communityId);
    if (community == null) {
      throw Exception('Community not found.');
    }
    return community;
  }

  static Future<CommunityMember> requireActiveMember(
    Session session,
    int communityId,
    String userId,
  ) async {
    final member = await CommunityMember.db.findFirstRow(
      session,
      where: (t) =>
          t.communityId.equals(communityId) & t.userId.equals(userId),
    );
    if (member == null || member.status != 'active') {
      throw Exception('Active community membership required.');
    }
    return member;
  }

  static Future<CommunityMember> requireModeratorOrAdmin(
    Session session,
    int communityId,
    String userId,
  ) async {
    final member = await requireActiveMember(session, communityId, userId);
    if (member.role != 'moderator' && member.role != 'admin') {
      throw Exception('Moderator or admin role required.');
    }
    return member;
  }

  static Future<void> requireCanBrowseCommunity(
    Session session,
    int communityId,
    String? userId,
  ) async {
    final community = await requireCommunity(session, communityId);
    if (community.mode == 'public') {
      return;
    }
    if (userId == null || userId.isEmpty) {
      throw Exception('Authentication required for this community.');
    }
    await requireActiveMember(session, communityId, userId);
  }
}
