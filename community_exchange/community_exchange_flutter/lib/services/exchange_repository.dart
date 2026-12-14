import 'package:community_exchange_client/community_exchange_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

abstract class ExchangeRepository {
  Future<UserProfile> getProfile();
  Future<UserProfile> updateProfile(String displayName);
  Future<void> signOut();

  Future<List<Community>> myCommunities();
  Future<List<Community>> listPublicCommunities();
  Future<Community> createCommunity(String name, String description, String mode);
  Future<CommunityMember> joinByInviteCode(String inviteCode);
  Future<CommunityMember?> getMyMembership(int communityId);

  Future<List<Listing>> feed(
    int communityId, {
    String? search,
    String? type,
    String? category,
    String sortBy = 'newest',
  });
  Future<Listing> createListing({
    required int communityId,
    required String type,
    required String category,
    required String title,
    required String description,
    required int? price,
    required String zone,
    required String zoneNote,
    String? verificationQuestion,
  });
  Future<Listing> updateStatus(int listingId, String status);
  Future<Listing> renewListing(int listingId);
  Future<bool> deleteListing(int listingId);
  Future<List<Listing>> listMyListings();
  Future<bool> toggleFavourite(int listingId);
  Future<List<Listing>> listSaved();

  Future<Conversation> startOrGetConversation(int listingId, {String? claimAnswer});
  Future<Conversation> acceptFoundClaim(int conversationId);
  Future<Conversation> rejectFoundClaim(int conversationId);
  Future<Message> sendMessage(int conversationId, String body);
  Future<List<Message>> listMessages(int conversationId);
  Stream<Message> streamMessages(int conversationId);
  Future<Conversation> blockConversation(int conversationId);
  Future<List<Conversation>> listMyConversations();

  Future<Report> reportTarget(int communityId, String targetType, String targetId, String reason);
  Future<List<Report>> getOpenReports(int communityId);
  Future<List<CommunityMember>> getPendingMembers(int communityId);
  Future<CommunityMember> approveMember(int communityId, String targetUserId);
  Future<Listing> removeListing(int listingId, String reason);
  Future<Community> rotateInviteCode(int communityId);
  Future<List<ModerationAction>> getAuditLog(int communityId);
}

class ServerpodExchangeRepository implements ExchangeRepository {
  final Client client;
  ServerpodExchangeRepository(this.client);

  @override
  Future<UserProfile> getProfile() => client.profile.getProfile();
  @override
  Future<UserProfile> updateProfile(String displayName) =>
      client.profile.updateProfile(displayName);
  @override
  Future<void> signOut() => client.auth.signOutDevice();

  @override
  Future<List<Community>> myCommunities() => client.community.myCommunities();
  @override
  Future<List<Community>> listPublicCommunities() =>
      client.community.listPublicCommunities();
  @override
  Future<Community> createCommunity(String name, String description, String mode) =>
      client.community.createCommunity(name, description, mode);
  @override
  Future<CommunityMember> joinByInviteCode(String inviteCode) =>
      client.community.joinByInviteCode(inviteCode);
  @override
  Future<CommunityMember?> getMyMembership(int communityId) =>
      client.community.getMyMembership(communityId);

  @override
  Future<List<Listing>> feed(
    int communityId, {
    String? search,
    String? type,
    String? category,
    String sortBy = 'newest',
  }) =>
      client.listing.feed(
        communityId,
        search: search,
        type: type,
        category: category,
        sortBy: sortBy,
      );

  @override
  Future<Listing> createListing({
    required int communityId,
    required String type,
    required String category,
    required String title,
    required String description,
    required int? price,
    required String zone,
    required String zoneNote,
    String? verificationQuestion,
  }) =>
      client.listing.create(
        communityId,
        type,
        category,
        title,
        description,
        price,
        zone,
        zoneNote,
        verificationQuestion: verificationQuestion,
      );

  @override
  Future<Listing> updateStatus(int listingId, String status) =>
      client.listing.updateStatus(listingId, status);
  @override
  Future<Listing> renewListing(int listingId) => client.listing.renew(listingId);
  @override
  Future<bool> deleteListing(int listingId) => client.listing.delete(listingId);
  @override
  Future<List<Listing>> listMyListings() => client.listing.listMyListings();
  @override
  Future<bool> toggleFavourite(int listingId) =>
      client.listing.toggleFavourite(listingId);
  @override
  Future<List<Listing>> listSaved() => client.listing.listSaved();

  @override
  Future<Conversation> startOrGetConversation(int listingId, {String? claimAnswer}) =>
      client.chat.startOrGetConversation(listingId, claimAnswer: claimAnswer);
  @override
  Future<Conversation> acceptFoundClaim(int conversationId) =>
      client.chat.acceptFoundClaim(conversationId);
  @override
  Future<Conversation> rejectFoundClaim(int conversationId) =>
      client.chat.rejectFoundClaim(conversationId);
  @override
  Future<Message> sendMessage(int conversationId, String body) =>
      client.chat.sendMessage(conversationId, body);
  @override
  Future<List<Message>> listMessages(int conversationId) =>
      client.chat.listMessages(conversationId);
  @override
  Stream<Message> streamMessages(int conversationId) =>
      client.chat.streamMessages(conversationId);
  @override
  Future<Conversation> blockConversation(int conversationId) =>
      client.chat.blockConversation(conversationId);
  @override
  Future<List<Conversation>> listMyConversations() =>
      client.chat.listMyConversations();

  @override
  Future<Report> reportTarget(
    int communityId,
    String targetType,
    String targetId,
    String reason,
  ) =>
      client.moderation.reportTarget(communityId, targetType, targetId, reason);
  @override
  Future<List<Report>> getOpenReports(int communityId) =>
      client.moderation.getOpenReports(communityId);
  @override
  Future<List<CommunityMember>> getPendingMembers(int communityId) =>
      client.moderation.getPendingMembers(communityId);
  @override
  Future<CommunityMember> approveMember(int communityId, String targetUserId) =>
      client.moderation.approveMember(communityId, targetUserId);
  @override
  Future<Listing> removeListing(int listingId, String reason) =>
      client.moderation.removeListing(listingId, reason);
  @override
  Future<Community> rotateInviteCode(int communityId) =>
      client.moderation.rotateInviteCode(communityId);
  @override
  Future<List<ModerationAction>> getAuditLog(int communityId) =>
      client.moderation.getAuditLog(communityId);
}
