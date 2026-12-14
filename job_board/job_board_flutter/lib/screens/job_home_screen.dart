import 'package:flutter/material.dart';
import 'package:job_board_client/job_board_client.dart';

import '../services/job_repository.dart';
import '../theme/app_theme.dart';

class JobHomeScreen extends StatefulWidget {
  final JobRepository repository;
  const JobHomeScreen({super.key, required this.repository});

  @override
  State<JobHomeScreen> createState() => _JobHomeScreenState();
}

class _JobHomeScreenState extends State<JobHomeScreen> {
  int _tab = 0;
  UserProfile? _profile;
  List<JobPost> _openings = [];
  List<Application> _myApps = [];
  List<JobPost> _pending = [];
  bool _loading = true;
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final profile = await widget.repository.getProfile();
      final openings = await widget.repository.browse(search: _searchCtrl.text);
      final apps = await widget.repository.myApplications();
      final pending = profile.role == 'moderator'
          ? await widget.repository.pendingPosts()
          : <JobPost>[];
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _openings = openings;
        _myApps = apps;
        _pending = pending;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['Openings', 'My Applications', 'Moderation'];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_tab]),
        actions: [
          IconButton(tooltip: 'Refresh', onPressed: _load, icon: const Icon(Icons.refresh)),
          IconButton(
            tooltip: 'Sign out',
            onPressed: widget.repository.signOut,
            icon: const Icon(Icons.logout, color: AppColors.danger),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : IndexedStack(
              index: _tab,
              children: [
                _buildOpeningsTab(),
                _buildMyAppsTab(),
                _buildModerationTab(),
              ],
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.work_outline), label: 'Openings'),
          NavigationDestination(icon: Icon(Icons.description_outlined), label: 'Applications'),
          NavigationDestination(icon: Icon(Icons.shield_outlined), label: 'Moderate'),
        ],
      ),
    );
  }

  Widget _buildOpeningsTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchCtrl,
                      decoration: const InputDecoration(labelText: 'Search openings'),
                      onSubmitted: (_) => _load(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(onPressed: _load, child: const Text('Search')),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: _openings.isEmpty
                  ? const Center(
                      child: Text('No approved openings found.', style: TextStyle(color: AppColors.greyText)),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: _openings.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final p = _openings[index];
                        return Card(
                          child: ListTile(
                            title: Text(p.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text('${p.company} • ${p.location} • ${p.jobType}'),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMyAppsTab() {
    if (_myApps.isEmpty) {
      return const Center(
        child: Text('No applications submitted yet.', style: TextStyle(color: AppColors.greyText)),
      );
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _myApps.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final a = _myApps[index];
            return Card(
              child: ListTile(
                title: Text('Opening #${a.jobPostId}'),
                subtitle: Text(a.coverNote),
                trailing: Text(
                  a.status.toUpperCase(),
                  style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.w600),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildModerationTab() {
    if (_profile?.role != 'moderator') {
      return const Center(
        child: Text('Moderator role required.', style: TextStyle(color: AppColors.greyText)),
      );
    }
    if (_pending.isEmpty) {
      return const Center(
        child: Text('No pending job posts.', style: TextStyle(color: AppColors.greyText)),
      );
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _pending.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final p = _pending[index];
            return Card(
              child: ListTile(
                title: Text(p.title),
                subtitle: Text(p.company),
                trailing: ElevatedButton(
                  onPressed: () async {
                    await widget.repository.approvePost(p.id!);
                    await _load();
                  },
                  child: const Text('Approve'),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
