import 'package:community_exchange_client/community_exchange_client.dart';
import 'package:flutter/material.dart';

import '../services/exchange_repository.dart';
import '../theme/app_theme.dart';
import 'chat_thread_screen.dart';
import 'listing_detail_and_editor.dart';

class ExchangeHomeScreen extends StatefulWidget {
  final ExchangeRepository repository;

  const ExchangeHomeScreen({
    super.key,
    required this.repository,
  });

  @override
  State<ExchangeHomeScreen> createState() => _ExchangeHomeScreenState();
}

class _ExchangeHomeScreenState extends State<ExchangeHomeScreen> {
  int _tab = 0;

  UserProfile? _profile;
  List<Community> _myCommunities = [];
  Community? _activeCommunity;
  CommunityMember? _activeMembership;

  List<Listing> _feed = [];
  String _searchQuery = '';
  String? _typeFilter;
  String? _categoryFilter;
  String _sortBy = 'newest';
  bool _loadingFeed = false;

  List<Listing> _saved = [];
  List<Listing> _myListings = [];
  List<Conversation> _conversations = [];

  List<Report> _reports = [];
  List<CommunityMember> _pendingMembers = [];
  List<ModerationAction> _auditLog = [];

  final _searchController = TextEditingController();
  final _inviteController = TextEditingController();
  final _displayNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _inviteController.dispose();
    _displayNameController.dispose();
    super.dispose();
  }

  Future<void> _bootstrap() async {
    try {
      final profile = await widget.repository.getProfile();
      final comms = await widget.repository.myCommunities();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _displayNameController.text = profile.displayName;
        _myCommunities = comms;
        if (comms.isNotEmpty) {
          _activeCommunity ??= comms.first;
        }
      });
      if (_activeCommunity != null) {
        await _selectCommunity(_activeCommunity!);
      }
    } catch (_) {}
  }

  Future<void> _selectCommunity(Community c) async {
    setState(() {
      _activeCommunity = c;
      _loadingFeed = true;
    });
    final membership = await widget.repository.getMyMembership(c.id!);
    final feed = await widget.repository.feed(
      c.id!,
      search: _searchQuery,
      type: _typeFilter,
      category: _categoryFilter,
      sortBy: _sortBy,
    );
    if (!mounted) return;
    setState(() {
      _activeMembership = membership;
      _feed = feed;
      _loadingFeed = false;
    });
  }

  Future<void> _refreshTabData() async {
    if (_tab == 1 && _activeCommunity != null) {
      await _selectCommunity(_activeCommunity!);
    } else if (_tab == 2) {
      final saved = await widget.repository.listSaved();
      if (mounted) setState(() => _saved = saved);
    } else if (_tab == 3) {
      final mine = await widget.repository.listMyListings();
      if (mounted) setState(() => _myListings = mine);
    } else if (_tab == 4) {
      final convs = await widget.repository.listMyConversations();
      if (mounted) setState(() => _conversations = convs);
    } else if (_tab == 5 &&
        _activeCommunity != null &&
        (_activeMembership?.role == 'moderator' ||
            _activeMembership?.role == 'admin')) {
      final reports = await widget.repository.getOpenReports(_activeCommunity!.id!);
      final pending = await widget.repository.getPendingMembers(_activeCommunity!.id!);
      final log = await widget.repository.getAuditLog(_activeCommunity!.id!);
      if (mounted) {
        setState(() {
          _reports = reports;
          _pendingMembers = pending;
          _auditLog = log;
        });
      }
    }
  }

  Future<void> _showCreateCommunityDialog() async {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    String mode = 'private';

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: AppColors.background,
          title: const Text('Create Community'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Community Name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: mode,
                decoration: const InputDecoration(labelText: 'Access Mode'),
                items: const [
                  DropdownMenuItem(value: 'private', child: Text('Private (Invite Code)')),
                  DropdownMenuItem(value: 'approval', child: Text('Approval Required')),
                  DropdownMenuItem(value: 'public', child: Text('Public Browse')),
                ],
                onChanged: (v) => setLocal(() => mode = v ?? 'private'),
              ),
            ],
          ),
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameCtrl.text.trim().isEmpty) return;
                final comm = await widget.repository.createCommunity(
                  nameCtrl.text,
                  descCtrl.text,
                  mode,
                );
                if (ctx.mounted) {
                  Navigator.pop(ctx, true);
                }
                await _bootstrap();
                await _selectCommunity(comm);
              },
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
    if (created == true && mounted) {
      setState(() => _tab = 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 800;
    final isMod = _activeMembership?.role == 'moderator' ||
        _activeMembership?.role == 'admin';

    final pages = [
      _buildCommunitiesTab(),
      _buildFeedTab(),
      _buildListingsList(_saved, emptyText: 'No saved listings yet.'),
      _buildListingsList(_myListings, emptyText: 'You have not posted any listings yet.'),
      _buildChatsTab(),
      _buildModerationTab(isMod),
      _buildProfileTab(),
    ];

    final titles = [
      'Communities',
      _activeCommunity?.name ?? 'Feed',
      'Saved',
      'My Listings',
      'Chats',
      'Moderator Queue',
      'Profile',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_tab]),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _refreshTabData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  backgroundColor: AppColors.surfaceLight,
                  selectedIndex: _tab,
                  onDestinationSelected: (i) {
                    setState(() => _tab = i);
                    _refreshTabData();
                  },
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(icon: Icon(Icons.groups_outlined), label: Text('Communities')),
                    NavigationRailDestination(icon: Icon(Icons.storefront_outlined), label: Text('Feed')),
                    NavigationRailDestination(icon: Icon(Icons.bookmark_border), label: Text('Saved')),
                    NavigationRailDestination(icon: Icon(Icons.inventory_2_outlined), label: Text('Mine')),
                    NavigationRailDestination(icon: Icon(Icons.chat_bubble_outline), label: Text('Chats')),
                    NavigationRailDestination(icon: Icon(Icons.shield_outlined), label: Text('Moderate')),
                    NavigationRailDestination(icon: Icon(Icons.person_outline), label: Text('Profile')),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: pages[_tab]),
              ],
            )
          : pages[_tab],
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (i) {
                setState(() => _tab = i);
                _refreshTabData();
              },
              destinations: const [
                NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'Groups'),
                NavigationDestination(icon: Icon(Icons.storefront_outlined), label: 'Feed'),
                NavigationDestination(icon: Icon(Icons.bookmark_border), label: 'Saved'),
                NavigationDestination(icon: Icon(Icons.inventory_2_outlined), label: 'Mine'),
                NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Chats'),
                NavigationDestination(icon: Icon(Icons.shield_outlined), label: 'Mod'),
                NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
              ],
            ),
      floatingActionButton: (_tab == 1 && _activeCommunity != null)
          ? FloatingActionButton.extended(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              elevation: 0,
              onPressed: () async {
                final created = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => ListingEditorScreen(
                      repository: widget.repository,
                      communityId: _activeCommunity!.id!,
                    ),
                  ),
                );
                if (created == true) {
                  await _selectCommunity(_activeCommunity!);
                }
              },
              icon: const Icon(Icons.add),
              label: const Text('Post Listing'),
            )
          : null,
    );
  }

  Widget _buildCommunitiesTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Join with Invite Code', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _inviteController,
                            decoration: const InputDecoration(
                              labelText: 'Invite Code',
                              hintText: 'e.g. ABCD1234',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () async {
                            try {
                              await widget.repository.joinByInviteCode(_inviteController.text);
                              _inviteController.clear();
                              await _bootstrap();
                            } catch (e) {
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
                              }
                            }
                          },
                          child: const Text('Join'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _showCreateCommunityDialog,
                      icon: const Icon(Icons.add),
                      label: const Text('Create New Community'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('My Communities', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            if (_myCommunities.isEmpty)
              const Text('No communities joined yet.', style: TextStyle(color: AppColors.greyText))
            else
              ..._myCommunities.map((c) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text('${c.mode.toUpperCase()} • Code: ${c.inviteCode}'),
                        trailing: ElevatedButton(
                          onPressed: () async {
                            await _selectCommunity(c);
                            if (mounted) setState(() => _tab = 1);
                          },
                          child: const Text('Open Feed'),
                        ),
                      ),
                    ),
                  )),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedTab() {
    if (_activeCommunity == null) {
      return const Center(
        child: Text('Join or create a community first.', style: TextStyle(color: AppColors.greyText)),
      );
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 240,
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(labelText: 'Search feed'),
                  onSubmitted: (v) {
                    _searchQuery = v;
                    _selectCommunity(_activeCommunity!);
                  },
                ),
              ),
              DropdownButton<String?>(
                value: _typeFilter,
                hint: const Text('All Types'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('All Types')),
                  ...kListingTypes.map((t) => DropdownMenuItem(value: t, child: Text(t.toUpperCase()))),
                ],
                onChanged: (v) {
                  _typeFilter = v;
                  _selectCommunity(_activeCommunity!);
                },
              ),
              DropdownButton<String?>(
                value: _categoryFilter,
                hint: const Text('All Categories'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('All Categories')),
                  ...kCategories.map((c) => DropdownMenuItem(value: c, child: Text(c))),
                ],
                onChanged: (v) {
                  _categoryFilter = v;
                  _selectCommunity(_activeCommunity!);
                },
              ),
              DropdownButton<String>(
                value: _sortBy,
                items: const [
                  DropdownMenuItem(value: 'newest', child: Text('Newest')),
                  DropdownMenuItem(value: 'priceAsc', child: Text('Price: Low-High')),
                  DropdownMenuItem(value: 'priceDesc', child: Text('Price: High-Low')),
                ],
                onChanged: (v) {
                  _sortBy = v ?? 'newest';
                  _selectCommunity(_activeCommunity!);
                },
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: _loadingFeed
              ? const Center(child: CircularProgressIndicator())
              : _buildListingsList(_feed, emptyText: 'No active listings in this community.'),
        ),
      ],
    );
  }

  Widget _buildListingsList(List<Listing> items, {required String emptyText}) {
    if (items.isEmpty) {
      return Center(child: Text(emptyText, style: const TextStyle(color: AppColors.greyText)));
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = items[index];
            final priceLabel = item.type == 'free'
                ? 'FREE'
                : item.price != null
                    ? '\$${item.price}'
                    : item.type.toUpperCase();
            return Card(
              child: ListTile(
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ListingDetailScreen(
                        repository: widget.repository,
                        listing: item,
                        currentUserId: _profile?.userId ?? '',
                      ),
                    ),
                  );
                  _refreshTabData();
                },
                title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('${item.category} • ${item.zone} • ${item.status}'),
                trailing: Text(
                  priceLabel,
                  style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.w600),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildChatsTab() {
    if (_conversations.isEmpty) {
      return const Center(
        child: Text('No conversations yet.', style: TextStyle(color: AppColors.greyText)),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _conversations.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final conv = _conversations[index];
        return Card(
          child: ListTile(
            title: Text('Listing #${conv.listingId}'),
            subtitle: Text('Claim status: ${conv.claimStatus}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ChatThreadScreen(
                  repository: widget.repository,
                  conversation: conv,
                  currentUserId: _profile?.userId ?? '',
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildModerationTab(bool isMod) {
    if (_activeCommunity == null || !isMod) {
      return const Center(
        child: Text(
          'Moderator or admin role required for this community.',
          style: TextStyle(color: AppColors.greyText),
        ),
      );
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Invite Code: ${_activeCommunity!.inviteCode}', style: const TextStyle(fontWeight: FontWeight.w600)),
                OutlinedButton(
                  onPressed: () async {
                    final updated = await widget.repository.rotateInviteCode(_activeCommunity!.id!);
                    setState(() => _activeCommunity = updated);
                    _refreshTabData();
                  },
                  child: const Text('Rotate Invite Code'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Pending Members', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            if (_pendingMembers.isEmpty)
              const Text('None', style: TextStyle(color: AppColors.greyText))
            else
              ..._pendingMembers.map((m) => ListTile(
                    title: Text(m.userId),
                    trailing: ElevatedButton(
                      onPressed: () async {
                        await widget.repository.approveMember(_activeCommunity!.id!, m.userId);
                        _refreshTabData();
                      },
                      child: const Text('Approve'),
                    ),
                  )),
            const SizedBox(height: 16),
            const Text('Open Reports', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            if (_reports.isEmpty)
              const Text('No open reports.', style: TextStyle(color: AppColors.greyText))
            else
              ..._reports.map((r) => Card(
                    child: ListTile(
                      title: Text('${r.targetType} #${r.targetId}'),
                      subtitle: Text(r.reason),
                      trailing: r.targetType == 'listing'
                          ? ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
                              onPressed: () async {
                                await widget.repository.removeListing(int.parse(r.targetId), r.reason);
                                _refreshTabData();
                              },
                              child: const Text('Remove'),
                            )
                          : null,
                    ),
                  )),
            const SizedBox(height: 16),
            const Text('Audit Log', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ..._auditLog.map((a) => ListTile(
                  dense: true,
                  title: Text('${a.action} (${a.targetId})'),
                  subtitle: Text(a.reason),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text('Member ID: ${_profile?.userId ?? ''}', style: const TextStyle(fontSize: 13, color: AppColors.greyText)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _displayNameController,
                    decoration: const InputDecoration(labelText: 'Display Name'),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () async {
                      final updated = await widget.repository.updateProfile(_displayNameController.text);
                      if (mounted) setState(() => _profile = updated);
                    },
                    child: const Text('Save Profile'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: widget.repository.signOut,
                    child: const Text('Sign Out', style: TextStyle(color: AppColors.danger)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
