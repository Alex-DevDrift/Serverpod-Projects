import 'dart:async';

import 'package:community_exchange/screens/exchange_home_screen.dart';
import 'package:community_exchange/services/exchange_repository.dart';
import 'package:community_exchange/theme/app_theme.dart';
import 'package:community_exchange_client/community_exchange_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeExchangeRepository implements ExchangeRepository {
  final List<Community> _communities = [
    Community(
      id: 1,
      name: 'Campus North',
      description: 'North block exchange',
      mode: 'private',
      inviteCode: 'CAMPUS01',
      createdByUserId: 'member-104',
      createdAt: DateTime.utc(2026, 1, 1),
    ),
  ];
  final List<Listing> _listings = [];
  int _nextListingId = 1;

  @override
  Future<UserProfile> getProfile() async => UserProfile(
        userId: 'member-104',
        displayName: 'Student Member 104',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<UserProfile> updateProfile(String displayName) async => getProfile();

  @override
  Future<void> signOut() async {}

  @override
  Future<List<Community>> myCommunities() async => _communities;

  @override
  Future<List<Community>> listPublicCommunities() async => [];

  @override
  Future<Community> createCommunity(String name, String description, String mode) async =>
      _communities.first;

  @override
  Future<CommunityMember> joinByInviteCode(String inviteCode) async => CommunityMember(
        communityId: 1,
        userId: 'member-104',
        role: 'admin',
        status: 'active',
        joinedAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<CommunityMember?> getMyMembership(int communityId) async => CommunityMember(
        communityId: communityId,
        userId: 'member-104',
        role: 'admin',
        status: 'active',
        joinedAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<List<Listing>> feed(
    int communityId, {
    String? search,
    String? type,
    String? category,
    String sortBy = 'newest',
  }) async =>
      _listings;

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
  }) async {
    final now = DateTime.now().toUtc();
    final item = Listing(
      id: _nextListingId++,
      communityId: communityId,
      ownerId: 'member-104',
      type: type,
      category: category,
      title: title,
      description: description,
      price: price,
      zone: zone,
      zoneNote: zoneNote,
      status: 'active',
      verificationQuestion: verificationQuestion,
      expiresAt: now.add(const Duration(days: 30)),
      createdAt: now,
      updatedAt: now,
    );
    _listings.add(item);
    return item;
  }

  @override
  Future<Listing> updateStatus(int listingId, String status) async => _listings.first;
  @override
  Future<Listing> renewListing(int listingId) async => _listings.first;
  @override
  Future<bool> deleteListing(int listingId) async => true;
  @override
  Future<List<Listing>> listMyListings() async => _listings;
  @override
  Future<bool> toggleFavourite(int listingId) async => true;
  @override
  Future<List<Listing>> listSaved() async => [];
  @override
  Future<Conversation> startOrGetConversation(int listingId, {String? claimAnswer}) async =>
      throw UnimplementedError();
  @override
  Future<Conversation> acceptFoundClaim(int conversationId) async => throw UnimplementedError();
  @override
  Future<Conversation> rejectFoundClaim(int conversationId) async => throw UnimplementedError();
  @override
  Future<Message> sendMessage(int conversationId, String body) async => throw UnimplementedError();
  @override
  Future<List<Message>> listMessages(int conversationId) async => [];
  @override
  Stream<Message> streamMessages(int conversationId) => const Stream.empty();
  @override
  Future<Conversation> blockConversation(int conversationId) async => throw UnimplementedError();
  @override
  Future<List<Conversation>> listMyConversations() async => [];
  @override
  Future<Report> reportTarget(int communityId, String targetType, String targetId, String reason) async =>
      throw UnimplementedError();
  @override
  Future<List<Report>> getOpenReports(int communityId) async => [];
  @override
  Future<List<CommunityMember>> getPendingMembers(int communityId) async => [];
  @override
  Future<CommunityMember> approveMember(int communityId, String targetUserId) async =>
      throw UnimplementedError();
  @override
  Future<Listing> removeListing(int listingId, String reason) async => throw UnimplementedError();
  @override
  Future<Community> rotateInviteCode(int communityId) async => _communities.first;
  @override
  Future<List<ModerationAction>> getAuditLog(int communityId) async => [];
}

void main() {
  testWidgets('ExchangeHomeScreen opens community feed and posts a listing', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: ExchangeHomeScreen(repository: FakeExchangeRepository()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Campus North'), findsOneWidget);
    await tester.tap(find.text('Open Feed'));
    await tester.pumpAndSettle();

    expect(find.text('No active listings in this community.'), findsOneWidget);

    await tester.tap(find.text('Post Listing'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Title'), 'Graph Paper Pad');
    await tester.enterText(find.widgetWithText(TextField, 'Description'), 'Unused pad');
    await tester.enterText(find.widgetWithText(TextField, 'Price (whole units > 0)'), '50');
    await tester.tap(find.text('Publish Listing'));
    await tester.pumpAndSettle();

    expect(find.text('Graph Paper Pad'), findsOneWidget);
  });
}
