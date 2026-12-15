import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:team_chat/screens/chat_home_screen.dart';
import 'package:team_chat/services/chat_repository.dart';
import 'package:team_chat/theme/app_theme.dart';
import 'package:team_chat_client/team_chat_client.dart';

class _FakeChatRepository implements ChatRepository {
  final List<Channel> _channels = [];
  final List<ChatMessage> _messages = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<Channel> createChannel({
    required String name,
    required String topic,
    bool isPrivate = true,
  }) async {
    final ch = Channel(
      id: _channels.length + 1,
      name: name,
      topic: topic,
      ownerId: _userId,
      isPrivate: isPrivate,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _channels.add(ch);
    return ch;
  }

  @override
  Future<List<ChannelSummary>> listMyChannels() async => _channels
      .map((c) => ChannelSummary(channel: c, unreadCount: 0, memberCount: 1))
      .toList();

  @override
  Future<List<ChatMessage>> openChannel(int channelId) async =>
      _messages.where((m) => m.channelId == channelId).toList();

  @override
  Future<ChatMessage> sendMessage({
    required int channelId,
    required String body,
  }) async {
    final msg = ChatMessage(
      id: _messages.length + 1,
      channelId: channelId,
      senderId: _userId,
      senderName: 'Member 111111',
      body: body,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _messages.add(msg);
    return msg;
  }

  @override
  Future<List<ChannelMember>> listMembers(int channelId) async => [
        ChannelMember(
          id: 1,
          channelId: channelId,
          userId: _userId,
          displayName: 'Member 111111',
          isOnline: true,
          lastReadAt: DateTime.utc(2026, 1, 1),
          lastSeenAt: DateTime.utc(2026, 1, 1),
        ),
      ];

  @override
  Future<List<ChatMessage>> searchMessages({
    required int channelId,
    required String query,
  }) async =>
      _messages.where((m) => m.body.contains(query)).toList();
}

void main() {
  testWidgets('Create channel, open it, and send message', (tester) async {
    final repo = _FakeChatRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: ChatHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'New channel'),
      'engineering',
    );
    await tester.tap(find.text('Create Channel'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('#engineering'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Message'),
      'Hello team',
    );
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();

    expect(find.text('Hello team'), findsOneWidget);
  });
}
