import 'package:community_exchange_client/community_exchange_client.dart';
import 'package:flutter/material.dart';

import '../services/exchange_repository.dart';
import '../theme/app_theme.dart';
import 'chat_thread_screen.dart';

const kListingTypes = ['sell', 'free', 'wanted', 'lost', 'found'];
const kCategories = [
  'Books',
  'Electronics',
  'Furniture',
  'Stationery',
  'Clothing',
  'Sports',
  'Tickets',
  'Other',
];
const kZones = [
  'Library',
  'Hostel Block',
  'Main Gate',
  'Canteen',
  'Office Floor',
];

class ListingDetailScreen extends StatefulWidget {
  final ExchangeRepository repository;
  final Listing listing;
  final String currentUserId;

  const ListingDetailScreen({
    super.key,
    required this.repository,
    required this.listing,
    required this.currentUserId,
  });

  @override
  State<ListingDetailScreen> createState() => _ListingDetailScreenState();
}

class _ListingDetailScreenState extends State<ListingDetailScreen> {
  late Listing _listing;
  bool _busy = false;
  final _claimAnswerController = TextEditingController();
  final _reportController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _listing = widget.listing;
  }

  @override
  void dispose() {
    _claimAnswerController.dispose();
    _reportController.dispose();
    super.dispose();
  }

  bool get _isOwner => _listing.ownerId == widget.currentUserId;

  Future<void> _startChat() async {
    String? answer;
    if (_listing.type == 'found') {
      answer = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.background,
          title: const Text('Verify Found Item'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _listing.verificationQuestion ?? 'Describe an identifying detail:',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _claimAnswerController,
                decoration: const InputDecoration(
                  labelText: 'Your answer',
                  hintText: 'Only the finder sees this',
                ),
              ),
            ],
          ),
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, _claimAnswerController.text),
              child: const Text('Submit Claim'),
            ),
          ],
        ),
      );
      if (answer == null || answer.trim().isEmpty) return;
    }

    setState(() => _busy = true);
    try {
      final conv = await widget.repository.startOrGetConversation(
        _listing.id!,
        claimAnswer: answer,
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ChatThreadScreen(
            repository: widget.repository,
            conversation: conv,
            listing: _listing,
            currentUserId: widget.currentUserId,
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _updateStatus(String status) async {
    setState(() => _busy = true);
    try {
      final updated = await widget.repository.updateStatus(_listing.id!, status);
      if (mounted) setState(() => _listing = updated);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _report() async {
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text('Report Listing'),
        content: TextField(
          controller: _reportController,
          decoration: const InputDecoration(
            labelText: 'Reason',
            hintText: 'Describe the issue',
          ),
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(ctx, _reportController.text),
            child: const Text('Submit Report'),
          ),
        ],
      ),
    );
    if (reason == null || reason.trim().isEmpty) return;
    await widget.repository.reportTarget(
      _listing.communityId,
      'listing',
      '${_listing.id}',
      reason.trim(),
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Report submitted to moderators.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final priceText = _listing.type == 'free'
        ? 'Free'
        : _listing.price != null
            ? '\$${_listing.price}'
            : _listing.type.toUpperCase();

    return Scaffold(
      appBar: AppBar(
        title: Text(_listing.title),
        actions: [
          IconButton(
            tooltip: 'Save to favourites',
            onPressed: _busy
                ? null
                : () async {
                    final saved = await widget.repository.toggleFavourite(_listing.id!);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(saved ? 'Saved!' : 'Removed from saved.')),
                      );
                    }
                  },
            icon: const Icon(Icons.bookmark_border),
          ),
          if (!_isOwner)
            IconButton(
              tooltip: 'Report listing',
              onPressed: _busy ? null : _report,
              icon: const Icon(Icons.flag_outlined, color: AppColors.danger),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _Tag(_listing.type.toUpperCase(), AppColors.accent),
                          _Tag(_listing.category, AppColors.ink),
                          _Tag('Status: ${_listing.status}', AppColors.greyText),
                          _Tag('${_listing.zone}', AppColors.greyText),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        _listing.title,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        priceText,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.accent,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(_listing.description, style: const TextStyle(fontSize: 16)),
                      if (_listing.zoneNote.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          'Pickup Zone Note: ${_listing.zoneNote}',
                          style: const TextStyle(fontSize: 13, color: AppColors.greyText),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (!_isOwner)
                ElevatedButton.icon(
                  onPressed: _busy ? null : _startChat,
                  icon: const Icon(Icons.chat_bubble_outline),
                  label: Text(
                    _listing.type == 'found'
                        ? 'Answer Verification & Request Chat'
                        : 'Message Owner',
                  ),
                ),
              if (_isOwner) ...[
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    OutlinedButton(
                      onPressed: _busy ? null : () => _updateStatus('reserved'),
                      child: const Text('Mark Reserved'),
                    ),
                    OutlinedButton(
                      onPressed: _busy
                          ? null
                          : () => _updateStatus(
                                _listing.type == 'found'
                                    ? 'returned'
                                    : _listing.type == 'lost'
                                        ? 'claimed'
                                        : 'sold',
                              ),
                      child: Text(
                        _listing.type == 'found'
                            ? 'Mark Returned'
                            : _listing.type == 'lost'
                                ? 'Mark Claimed'
                                : 'Mark Sold',
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _busy
                          ? null
                          : () async {
                              final renewed =
                                  await widget.repository.renewListing(_listing.id!);
                              if (mounted) setState(() => _listing = renewed);
                            },
                      child: const Text('Renew 30 Days'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class ListingEditorScreen extends StatefulWidget {
  final ExchangeRepository repository;
  final int communityId;

  const ListingEditorScreen({
    super.key,
    required this.repository,
    required this.communityId,
  });

  @override
  State<ListingEditorScreen> createState() => _ListingEditorScreenState();
}

class _ListingEditorScreenState extends State<ListingEditorScreen> {
  String _type = 'sell';
  String _category = 'Books';
  String _zone = 'Library';
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _zoneNoteController = TextEditingController();
  final _questionController = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _zoneNoteController.dispose();
    _questionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      int? price;
      if (_type == 'sell') {
        price = int.tryParse(_priceController.text.trim());
      } else if (_type == 'free') {
        price = 0;
      } else if (_type == 'wanted' && _priceController.text.trim().isNotEmpty) {
        price = int.tryParse(_priceController.text.trim());
      }

      await widget.repository.createListing(
        communityId: widget.communityId,
        type: _type,
        category: _category,
        title: _titleController.text,
        description: _descController.text,
        price: price,
        zone: _zone,
        zoneNote: _zoneNoteController.text,
        verificationQuestion: _type == 'found' ? _questionController.text : null,
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString().replaceFirst('Exception: ', '');
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Listing')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (_error != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    border: Border.all(color: AppColors.danger),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(_error!, style: const TextStyle(color: AppColors.danger)),
                ),
                const SizedBox(height: 12),
              ],
              if (_type == 'found') ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    border: Border.all(color: AppColors.warning),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Safety Notice: Never photograph serial numbers or full ID cards. Set a hidden verification question so only the real owner can claim.',
                    style: TextStyle(color: AppColors.warning, fontSize: 13),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Listing Type'),
                items: kListingTypes
                    .map((t) => DropdownMenuItem(value: t, child: Text(t.toUpperCase())))
                    .toList(),
                onChanged: (v) => setState(() => _type = v ?? 'sell'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: kCategories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _category = v ?? 'Books'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _descController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              if (_type == 'sell' || _type == 'wanted') ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: _type == 'sell' ? 'Price (whole units > 0)' : 'Budget (optional)',
                  ),
                ),
              ],
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _zone,
                decoration: const InputDecoration(labelText: 'Exchange Zone'),
                items: kZones
                    .map((z) => DropdownMenuItem(value: z, child: Text(z)))
                    .toList(),
                onChanged: (v) => setState(() => _zone = v ?? 'Library'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _zoneNoteController,
                decoration: const InputDecoration(
                  labelText: 'Zone Note',
                  hintText: 'e.g. Near front desk at 5 PM',
                ),
              ),
              if (_type == 'found') ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _questionController,
                  decoration: const InputDecoration(
                    labelText: 'Hidden Verification Question',
                    hintText: 'e.g. What sticker is on the back?',
                  ),
                ),
              ],
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saving ? null : _submit,
                child: Text(_saving ? 'Publishing...' : 'Publish Listing'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final Color color;
  const _Tag(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(label, style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w500)),
    );
  }
}
