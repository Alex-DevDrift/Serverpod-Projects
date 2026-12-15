import 'package:team_chat_client/team_chat_client.dart';

abstract class ChatRepository {
  Future<List<ChannelSummary>> listMyChannels();
  Future<Channel> createChannel({
    required String name,
    required String topic,
    bool isPrivate = true,
  });
  Future<List<ChatMessage>> openChannel(int channelId);
  Future<ChatMessage> sendMessage({
    required int channelId,
    required String body,
  });
  Future<List<ChannelMember>> listMembers(int channelId);
  Future<List<ChatMessage>> searchMessages({
    required int channelId,
    required String query,
  });
}

class ServerpodChatRepository implements ChatRepository {
  ServerpodChatRepository(this.client);

  final Client client;

  @override
  Future<List<ChannelSummary>> listMyChannels() =>
      client.chat.listMyChannels();

  @override
  Future<Channel> createChannel({
    required String name,
    required String topic,
    bool isPrivate = true,
  }) =>
      client.chat.createChannel(name: name, topic: topic, isPrivate: isPrivate);

  @override
  Future<List<ChatMessage>> openChannel(int channelId) =>
      client.chat.openChannel(channelId);

  @override
  Future<ChatMessage> sendMessage({
    required int channelId,
    required String body,
  }) =>
      client.chat.sendMessage(channelId: channelId, body: body);

  @override
  Future<List<ChannelMember>> listMembers(int channelId) =>
      client.chat.listMembers(channelId);

  @override
  Future<List<ChatMessage>> searchMessages({
    required int channelId,
    required String query,
  }) =>
      client.chat.searchMessages(channelId: channelId, query: query);
}
