import 'dart:async';

import 'package:community_exchange_client/community_exchange_client.dart';
import 'package:flutter/material.dart';

import '../services/exchange_repository.dart';
import '../theme/app_theme.dart';

class ChatThreadScreen extends StatefulWidget {
  final ExchangeRepository repository;
  final Conversation conversation;
  final Listing? listing;
  final String currentUserId;

  const ChatThreadScreen({
    super.key,
    required this.repository,
    required this.conversation,
    this.listing,
    required this.currentUserId,
  });

  @override
  State<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends State<ChatThreadScreen> {
  late Conversation _conversation;
  List<Message> _messages = [];
  StreamSubscription<Message>? _sub;
  final _msgController = TextEditingController();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _conversation = widget.conversation;
    _loadAndSubscribe();
  }

  @override
  void dispose() {
    _sub?.cancel();
    _msgController.dispose();
    super.dispose();
  }

  Future<void> _loadAndSubscribe() async {
    try {
      final msgs = await widget.repository.listMessages(_conversation.id!);
      if (!mounted) return;
      setState(() {
        _messages = msgs;
        _loading = false;
      });
      _sub = widget.repository.streamMessages(_conversation.id!).listen((msg) {
        if (!mounted) return;
        if (_messages.every((m) => m.id != msg.id)) {
          setState(() => _messages.add(msg));
        }
      });
    } catch (e) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _send() async {
    final text = _msgController.text.trim();
    if (text.isEmpty) return;
    _msgController.clear();
    try {
      final msg = await widget.repository.sendMessage(_conversation.id!, text);
      if (mounted && _messages.every((m) => m.id != msg.id)) {
        setState(() => _messages.add(msg));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFinder = _conversation.ownerId == widget.currentUserId;
    final isLocked = _conversation.claimStatus != 'open';
    final isBlocked = _conversation.blockedByUserId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.listing?.title ?? 'Chat #${_conversation.id}'),
        actions: [
          if (!isBlocked)
            IconButton(
              tooltip: 'Block user in chat',
              onPressed: () async {
                final updated = await widget.repository.blockConversation(_conversation.id!);
                if (mounted) setState(() => _conversation = updated);
              },
              icon: const Icon(Icons.block, color: AppColors.danger),
            ),
        ],
      ),
      body: Column(
        children: [
          if (isLocked)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              color: AppColors.surfaceLight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Found-item verification (${_conversation.claimStatus})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.warning,
                    ),
                  ),
                  if (_conversation.claimAnswer != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text('Claimant answer: "${_conversation.claimAnswer}"'),
                    ),
                  if (isFinder && _conversation.claimStatus == 'pendingVerification')
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          ElevatedButton(
                            onPressed: () async {
                              final updated = await widget.repository
                                  .acceptFoundClaim(_conversation.id!);
                              if (mounted) setState(() => _conversation = updated);
                            },
                            child: const Text('Accept & Unlock Chat'),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton(
                            onPressed: () async {
                              final updated = await widget.repository
                                  .rejectFoundClaim(_conversation.id!);
                              if (mounted) setState(() => _conversation = updated);
                            },
                            child: const Text('Reject'),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          if (isBlocked)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: AppColors.surfaceLight,
              child: const Text(
                'This conversation is blocked.',
                style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.w600),
              ),
            ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _messages.isEmpty
                    ? const Center(
                        child: Text(
                          'No messages yet.',
                          style: TextStyle(color: AppColors.greyText),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: _messages.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final m = _messages[index];
                          final mine = m.senderId == widget.currentUserId;
                          return Align(
                            alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: mine ? AppColors.accent : AppColors.surfaceLight,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: mine ? AppColors.accent : AppColors.border,
                                ),
                              ),
                              child: Text(
                                m.body,
                                style: TextStyle(
                                  color: mine ? Colors.white : AppColors.ink,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _msgController,
                    enabled: !isLocked && !isBlocked,
                    decoration: const InputDecoration(
                      labelText: 'Message',
                      hintText: 'Coordinate pickup in a safe zone (no phone/email)',
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: (!isLocked && !isBlocked) ? _send : null,
                  child: const Text('Send'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
