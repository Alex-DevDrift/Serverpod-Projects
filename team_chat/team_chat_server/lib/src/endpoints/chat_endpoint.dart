import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class ChatEndpoint extends Endpoint {
  static String _channelTopic(int channelId) => 'team_chat_ch_$channelId';

  Future<Channel> createChannel(
    Session session, {
    required String name,
    required String topic,
    bool isPrivate = true,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 60) {
      throw ArgumentError('Channel name must be 1 to 60 characters.');
    }
    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final ch = await Channel.db.insertRow(
        session,
        Channel(
          name: cleanName,
          topic: topic.trim(),
          ownerId: userId,
          isPrivate: isPrivate,
          createdAt: now,
        ),
        transaction: transaction,
      );
      await ChannelMember.db.insertRow(
        session,
        ChannelMember(
          channelId: ch.id!,
          userId: userId,
          displayName: 'Member ${userId.toString().substring(0, 6)}',
          isOnline: true,
          lastReadAt: now,
          lastSeenAt: now,
        ),
        transaction: transaction,
      );
      return ch;
    });
  }

  Future<ChannelMember> addMember(
    Session session, {
    required int channelId,
    required UuidValue memberUserId,
    required String displayName,
  }) async {
    final userId = requireAuthUserId(session);
    final ch = await Channel.db.findById(session, channelId);
    if (ch == null || ch.ownerId != userId) {
      throw Exception('Channel owner permission required.');
    }
    final now = DateTime.now().toUtc();
    return ChannelMember.db.insertRow(
      session,
      ChannelMember(
        channelId: channelId,
        userId: memberUserId,
        displayName: displayName.trim().isEmpty
            ? 'Member ${memberUserId.toString().substring(0, 6)}'
            : displayName.trim(),
        isOnline: false,
        lastReadAt: now,
        lastSeenAt: now,
      ),
    );
  }

  Future<List<ChannelSummary>> listMyChannels(Session session) async {
    final userId = requireAuthUserId(session);
    final memberships = await ChannelMember.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final summaries = <ChannelSummary>[];
    for (final m in memberships) {
      final ch = await Channel.db.findById(session, m.channelId);
      if (ch == null) continue;
      final unread = await ChatMessage.db.count(
        session,
        where: (t) =>
            t.channelId.equals(m.channelId) &
            t.createdAt.greaterThan(m.lastReadAt) &
            t.senderId.notEquals(userId),
      );
      final memberCount = await ChannelMember.db.count(
        session,
        where: (t) => t.channelId.equals(m.channelId),
      );
      summaries.add(
        ChannelSummary(
          channel: ch,
          unreadCount: unread,
          memberCount: memberCount,
        ),
      );
    }
    return summaries;
  }

  Future<List<ChatMessage>> openChannel(
    Session session,
    int channelId,
  ) async {
    final userId = requireAuthUserId(session);
    final member = await _requireMember(session, channelId, userId);
    final now = DateTime.now().toUtc();
    await ChannelMember.db.updateRow(
      session,
      member.copyWith(isOnline: true, lastReadAt: now, lastSeenAt: now),
    );
    return ChatMessage.db.find(
      session,
      where: (t) => t.channelId.equals(channelId),
      orderByList: (t) => [t.createdAt.asc(), t.id.asc()],
    );
  }

  Future<ChatMessage> sendMessage(
    Session session, {
    required int channelId,
    required String body,
  }) async {
    final userId = requireAuthUserId(session);
    final member = await _requireMember(session, channelId, userId);
    final cleanBody = body.trim();
    if (cleanBody.isEmpty || cleanBody.length > 2000) {
      throw ArgumentError('Message must be 1 to 2000 characters.');
    }

    final now = DateTime.now().toUtc();
    final msg = await ChatMessage.db.insertRow(
      session,
      ChatMessage(
        channelId: channelId,
        senderId: userId,
        senderName: member.displayName,
        body: cleanBody,
        createdAt: now,
      ),
    );
    await ChannelMember.db.updateRow(
      session,
      member.copyWith(isOnline: true, lastReadAt: now, lastSeenAt: now),
    );
    await session.messages.postMessage(
      _channelTopic(channelId),
      ChatEvent(
        type: 'message',
        channelId: channelId,
        senderId: userId,
        senderName: member.displayName,
        body: cleanBody,
        createdAt: now,
      ),
    );
    return msg;
  }

  Future<void> setTyping(
    Session session, {
    required int channelId,
    required bool isTyping,
  }) async {
    final userId = requireAuthUserId(session);
    final member = await _requireMember(session, channelId, userId);
    await session.messages.postMessage(
      _channelTopic(channelId),
      ChatEvent(
        type: 'typing',
        channelId: channelId,
        senderId: userId,
        senderName: member.displayName,
        body: isTyping ? 'typing' : 'idle',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<ChatMessage>> searchMessages(
    Session session, {
    required int channelId,
    required String query,
  }) async {
    final userId = requireAuthUserId(session);
    await _requireMember(session, channelId, userId);
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final all = await ChatMessage.db.find(
      session,
      where: (t) => t.channelId.equals(channelId),
      orderByList: (t) => [t.createdAt.desc()],
    );
    return all.where((m) => m.body.toLowerCase().contains(q)).toList();
  }

  Future<List<ChannelMember>> listMembers(
    Session session,
    int channelId,
  ) async {
    final userId = requireAuthUserId(session);
    await _requireMember(session, channelId, userId);
    return ChannelMember.db.find(
      session,
      where: (t) => t.channelId.equals(channelId),
      orderByList: (t) => [t.displayName.asc()],
    );
  }

  Stream<ChatEvent> watchChannel(Session session, int channelId) async* {
    final userId = requireAuthUserId(session);
    await _requireMember(session, channelId, userId);
    final stream = session.messages.createStream<ChatEvent>(
      _channelTopic(channelId),
    );
    await for (final ev in stream) {
      yield ev;
    }
  }

  Future<ChannelMember> _requireMember(
    Session session,
    int channelId,
    UuidValue userId,
  ) async {
    final member = await ChannelMember.db.findFirstRow(
      session,
      where: (t) => t.channelId.equals(channelId) & t.userId.equals(userId),
    );
    if (member == null) {
      throw Exception('Non-members cannot access this channel.');
    }
    return member;
  }
}
