import 'dart:typed_data';

import 'package:community_exchange_server/src/generated/protocol.dart';
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given community_exchange endpoints', (sessionBuilder, endpoints) {
    final userA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
        {},
      ),
    );
    final userB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
        {},
      ),
    );
    final userC = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'cccccccc-cccc-cccc-cccc-cccccccccccc',
        {},
      ),
    );

    test('community isolation: Community A cannot see Community B listings', () async {
      final commA = await endpoints.community.createCommunity(
        userA,
        'Campus North',
        'North block exchange',
        'private',
      );
      final commB = await endpoints.community.createCommunity(
        userB,
        'Campus South',
        'South block exchange',
        'private',
      );

      final listingB = await endpoints.listing.create(
        userB,
        commB.id!,
        'sell',
        'Books',
        'Linear Algebra Textbook',
        'Clean copy',
        350,
        'Library',
        'Ground floor desk',
      );

      // User A (not in commB) cannot read commB feed or listingB by ID.
      await expectLater(
        endpoints.listing.feed(userA, commB.id!, sortBy: 'newest'),
        throwsException,
      );
      await expectLater(
        endpoints.listing.getById(userA, listingB.id!),
        throwsException,
      );

      // User A's own feed in commA is empty.
      final feedA = await endpoints.listing.feed(
        userA,
        commA.id!,
        sortBy: 'newest',
      );
      expect(feedA, isEmpty);
    });

    test('listing rules, photo validation, owner-only edit/delete, and moderator removal + audit log', () async {
      final comm = await endpoints.community.createCommunity(
        userA,
        'Hostel Block A',
        'Student exchange',
        'private',
      );
      await endpoints.community.joinByInviteCode(userB, comm.inviteCode);

      // Sell price > 0, Free = 0, Lost/Found = null.
      await expectLater(
        endpoints.listing.create(
          userB,
          comm.id!,
          'sell',
          'Electronics',
          'Desk Lamp',
          'Works well',
          0,
          'Hostel Block',
          'Room 104',
        ),
        throwsException,
      );

      final lamp = await endpoints.listing.create(
        userB,
        comm.id!,
        'sell',
        'Electronics',
        'Desk Lamp',
        'LED lamp',
        250,
        'Hostel Block',
        'Lobby',
      );

      // Photo validation: unsupported MIME rejected, valid PNG accepted.
      await expectLater(
        endpoints.listing.addPhoto(
          userB,
          lamp.id!,
          'application/pdf',
          ByteData.sublistView(Uint8List.fromList([1, 2, 3])),
        ),
        throwsException,
      );
      final photo = await endpoints.listing.addPhoto(
        userB,
        lamp.id!,
        'image/png',
        ByteData.sublistView(Uint8List.fromList([137, 80, 78, 71])),
      );
      expect(photo.mimeType, 'image/png');

      // User C (not owner) cannot edit or delete lamp.
      await endpoints.community.joinByInviteCode(userC, comm.inviteCode);
      await expectLater(
        endpoints.listing.update(
          userC,
          lamp.id!,
          'Hacked',
          'Hacked',
          1,
          'Main Gate',
          '',
        ),
        throwsException,
      );
      await expectLater(
        endpoints.listing.delete(userC, lamp.id!),
        throwsException,
      );

      // Moderator/Admin (User A) removes listing; appears in audit log.
      final removed = await endpoints.moderation.removeListing(
        userA,
        lamp.id!,
        'Duplicate post',
      );
      expect(removed.status, 'removed');

      final feedAfterRemove = await endpoints.listing.feed(
        userA,
        comm.id!,
        sortBy: 'newest',
      );
      expect(feedAfterRemove, isEmpty);

      final audit = await endpoints.moderation.getAuditLog(userA, comm.id!);
      expect(audit.length, 1);
      expect(audit.first.action, 'removeListing');
      expect(audit.first.targetId, '${lamp.id}');
    });

    test('found-item verification lock, real-time chat, block, and non-member stream rejection', () async {
      final comm = await endpoints.community.createCommunity(
        userA,
        'Main Campus',
        'Lost & Found',
        'private',
      );
      await endpoints.community.joinByInviteCode(userB, comm.inviteCode);

      final foundItem = await endpoints.listing.create(
        userA,
        comm.id!,
        'found',
        'Stationery',
        'Found Water Bottle',
        'Left near Main Gate',
        null,
        'Main Gate',
        'Security desk',
        verificationQuestion: 'What sticker is on the cap?',
      );

      // User B starts claim conversation -> locked until User A accepts.
      final conv = await endpoints.chat.startOrGetConversation(
        userB,
        foundItem.id!,
        claimAnswer: 'Green leaf sticker',
      );
      expect(conv.claimStatus, 'pendingVerification');

      // Chat is locked: User B cannot send message yet.
      await expectLater(
        endpoints.chat.sendMessage(userB, conv.id!, 'Can I pick it up?'),
        throwsException,
      );

      // User C (non-member) cannot join chat stream or send messages.
      await expectLater(
        endpoints.chat.streamMessages(userC, conv.id!).first,
        throwsException,
      );

      // Finder (User A) accepts claim -> chat opens.
      final opened = await endpoints.chat.acceptFoundClaim(userA, conv.id!);
      expect(opened.claimStatus, 'open');

      final msg = await endpoints.chat.sendMessage(
        userB,
        conv.id!,
        'Thank you! Meeting at Main Gate.',
      );
      expect(msg.body, 'Thank you! Meeting at Main Gate.');

      // Block conversation -> neither user can send messages.
      await endpoints.chat.blockConversation(userA, conv.id!);
      await expectLater(
        endpoints.chat.sendMessage(userB, conv.id!, 'Hello?'),
        throwsException,
      );
    });

    test('expired listing leaves feed and can be renewed by owner', () async {
      final comm = await endpoints.community.createCommunity(
        userA,
        'Office Floor 3',
        'Office exchange',
        'private',
      );
      final item = await endpoints.listing.create(
        userA,
        comm.id!,
        'free',
        'Books',
        'Dart Guide',
        'Free to pick up',
        0,
        'Office Floor',
        'Pantry shelf',
      );

      // Simulate 31 days passing by updating expiresAt directly in DB for test.
      final session = sessionBuilder.build();
      try {
        item.expiresAt = DateTime.now().toUtc().subtract(const Duration(days: 1));
        await Listing.db.updateRow(session, item);
      } finally {
        await session.close();
      }

      final expiredFeed = await endpoints.listing.feed(
        userA,
        comm.id!,
        sortBy: 'newest',
      );
      expect(expiredFeed, isEmpty);

      final renewed = await endpoints.listing.renew(userA, item.id!);
      expect(renewed.status, 'active');

      final renewedFeed = await endpoints.listing.feed(
        userA,
        comm.id!,
        sortBy: 'newest',
      );
      expect(renewedFeed.length, 1);
    });
  });
}
