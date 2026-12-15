import 'package:flutter/material.dart';
import 'package:team_chat_client/team_chat_client.dart';

import '../services/chat_repository.dart';
import '../theme/app_theme.dart';

class ChatHomeScreen extends StatefulWidget {
  const ChatHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final ChatRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<ChatHomeScreen> createState() => _ChatHomeScreenState();
}

class _ChatHomeScreenState extends State<ChatHomeScreen> {
  bool _loading = true;
  List<ChannelSummary> _channels = const [];
  ChannelSummary? _activeChannel;
  List<ChatMessage> _messages = const [];
  List<ChannelMember> _members = const [];

  final _channelNameController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadChannels();
  }

  @override
  void dispose() {
    _channelNameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _loadChannels() async {
    setState(() => _loading = true);
    final list = await widget.repository.listMyChannels();
    if (!mounted) return;
    setState(() {
      _channels = list;
      _loading = false;
    });
  }

  Future<void> _createChannel() async {
    final name = _channelNameController.text.trim();
    if (name.isEmpty) return;
    await widget.repository.createChannel(name: name, topic: 'Team channel');
    _channelNameController.clear();
    await _loadChannels();
  }

  Future<void> _openChannel(ChannelSummary summary) async {
    final id = summary.channel.id!;
    final msgs = await widget.repository.openChannel(id);
    final members = await widget.repository.listMembers(id);
    await _loadChannels();
    if (!mounted) return;
    setState(() {
      _activeChannel = summary;
      _messages = msgs;
      _members = members;
    });
  }

  Future<void> _sendMessage() async {
    final ch = _activeChannel;
    final body = _messageController.text.trim();
    if (ch?.channel.id == null || body.isEmpty) return;
    await widget.repository.sendMessage(
      channelId: ch!.channel.id!,
      body: body,
    );
    _messageController.clear();
    final msgs = await widget.repository.openChannel(ch.channel.id!);
    if (!mounted) return;
    setState(() => _messages = msgs);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _activeChannel == null
              ? 'Team Chat'
              : '#${_activeChannel!.channel.name}',
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          if (_activeChannel != null)
            TextButton(
              onPressed: () => setState(() => _activeChannel = null),
              child: const Text('Channels'),
            ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loadChannels,
            icon: const Icon(Icons.refresh),
          ),
          if (widget.onSignOut != null)
            IconButton(
              tooltip: 'Sign out',
              onPressed: widget.onSignOut,
              icon: const Icon(Icons.logout),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _activeChannel == null
                      ? _buildChannelsView()
                      : _buildThreadView(),
                ),
              ),
            ),
    );
  }

  Widget _buildChannelsView() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _channelNameController,
                decoration: const InputDecoration(labelText: 'New channel'),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: _createChannel,
              child: const Text('Create Channel'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_channels.isEmpty)
          const Expanded(
            child: Center(
              child: Text(
                'No channels yet. Create one above.',
                style: TextStyle(color: AppTheme.textSecondary),
              ),
            ),
          )
        else
          Expanded(
            child: ListView.separated(
              itemCount: _channels.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = _channels[index];
                return Card(
                  child: ListTile(
                    onTap: () => _openChannel(item),
                    title: Text(
                      '#${item.channel.name}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${item.memberCount} member(s)',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    trailing: item.unreadCount > 0
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.accent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${item.unreadCount}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          )
                        : null,
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildThreadView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Members online: ${_members.where((m) => m.isOnline).length}/${_members.length}',
          style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: _messages.isEmpty
              ? const Center(
                  child: Text(
                    'No messages yet.',
                    style: TextStyle(color: AppTheme.textSecondary),
                  ),
                )
              : ListView.separated(
                  itemCount: _messages.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final m = _messages[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              m.senderName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(m.body),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                decoration: const InputDecoration(labelText: 'Message'),
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: _sendMessage,
              child: const Text('Send'),
            ),
          ],
        ),
      ],
    );
  }
}
