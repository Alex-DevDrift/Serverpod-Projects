import 'package:serverpod/serverpod.dart' hide Message;

import '../generated/protocol.dart';
import '../helpers/community_auth_helper.dart';

/// Real-time listing chat with Found-item verification lock and user blocking.
class ChatEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static String _channelName(int conversationId) => 'chat_$conversationId';

  Future<Conversation> _requireParticipant(
    Session session,
    int conversationId,
    String userId,
  ) async {
    final conv = await Conversation.db.findById(session, conversationId);
    if (conv == null) {
      throw Exception('Conversation not found.');
    }
    if (conv.initiatorId != userId && conv.ownerId != userId) {
      throw Exception('Access denied.');
    }
    await CommunityAuthHelper.requireActiveMember(
      session,
      conv.communityId,
      userId,
    );
    return conv;
  }

  Future<Conversation> startOrGetConversation(
    Session session,
    int listingId, {
    String? claimAnswer,
  }) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null || listing.status == 'removed') {
      throw Exception('Listing not found.');
    }
    await CommunityAuthHelper.requireActiveMember(
      session,
      listing.communityId,
      userId,
    );
    if (listing.ownerId == userId) {
      throw Exception('You cannot start a chat with yourself.');
    }

    final existing = await Conversation.db.findFirstRow(
      session,
      where: (t) => t.listingId.equals(listingId) & t.initiatorId.equals(userId),
    );
    if (existing != null) {
      if (listing.type == 'found' &&
          existing.claimStatus != 'open' &&
          claimAnswer != null &&
          claimAnswer.trim().isNotEmpty) {
        existing.claimAnswer = claimAnswer.trim();
        existing.claimStatus = 'pendingVerification';
        existing.updatedAt = DateTime.now().toUtc();
        return Conversation.db.updateRow(session, existing);
      }
      return existing;
    }

    if (listing.type == 'found' &&
        (claimAnswer == null || claimAnswer.trim().isEmpty)) {
      throw Exception(
        'Please answer the finder\'s verification question before requesting chat.',
      );
    }

    final now = DateTime.now().toUtc();
    return Conversation.db.insertRow(
      session,
      Conversation(
        communityId: listing.communityId,
        listingId: listingId,
        initiatorId: userId,
        ownerId: listing.ownerId,
        claimStatus: listing.type == 'found' ? 'pendingVerification' : 'open',
        claimAnswer: listing.type == 'found' ? claimAnswer?.trim() : null,
        blockedByUserId: null,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<Conversation> acceptFoundClaim(
    Session session,
    int conversationId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final conv = await _requireParticipant(session, conversationId, userId);
    if (conv.ownerId != userId) {
      throw Exception('Only the finder can accept a claim.');
    }
    conv.claimStatus = 'open';
    conv.updatedAt = DateTime.now().toUtc();
    return Conversation.db.updateRow(session, conv);
  }

  Future<Conversation> rejectFoundClaim(
    Session session,
    int conversationId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final conv = await _requireParticipant(session, conversationId, userId);
    if (conv.ownerId != userId) {
      throw Exception('Only the finder can reject a claim.');
    }
    conv.claimStatus = 'rejected';
    conv.updatedAt = DateTime.now().toUtc();
    return Conversation.db.updateRow(session, conv);
  }

  Future<Message> sendMessage(
    Session session,
    int conversationId,
    String body,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final conv = await _requireParticipant(session, conversationId, userId);
    if (conv.claimStatus != 'open') {
      throw Exception(
        'Chat is locked until the finder accepts the verification answer.',
      );
    }
    if (conv.blockedByUserId != null) {
      throw Exception('Messaging is blocked in this conversation.');
    }
    final cleanBody = body.trim();
    if (cleanBody.isEmpty || cleanBody.length > 2000) {
      throw Exception('Message must be between 1 and 2000 characters.');
    }

    final now = DateTime.now().toUtc();
    final message = await Message.db.insertRow(
      session,
      Message(
        conversationId: conversationId,
        senderId: userId,
        body: cleanBody,
        createdAt: now,
      ),
    );
    conv.updatedAt = now;
    await Conversation.db.updateRow(session, conv);

    session.messages.postMessage(_channelName(conversationId), message);
    return message;
  }

  Future<List<Message>> listMessages(
    Session session,
    int conversationId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    await _requireParticipant(session, conversationId, userId);
    return Message.db.find(
      session,
      where: (t) => t.conversationId.equals(conversationId),
      orderBy: (t) => t.createdAt,
    );
  }

  Stream<Message> streamMessages(
    Session session,
    int conversationId,
  ) async* {
    final userId = CommunityAuthHelper.requireUserId(session);
    await _requireParticipant(session, conversationId, userId);
    yield* session.messages.createStream<Message>(_channelName(conversationId));
  }

  Future<Conversation> blockConversation(
    Session session,
    int conversationId,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final conv = await _requireParticipant(session, conversationId, userId);
    conv.blockedByUserId = userId;
    conv.updatedAt = DateTime.now().toUtc();
    return Conversation.db.updateRow(session, conv);
  }

  Future<List<Conversation>> listMyConversations(Session session) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    return Conversation.db.find(
      session,
      where: (t) => t.initiatorId.equals(userId) | t.ownerId.equals(userId),
      orderByList: (t) => [t.updatedAt.desc()],
    );
  }
}
