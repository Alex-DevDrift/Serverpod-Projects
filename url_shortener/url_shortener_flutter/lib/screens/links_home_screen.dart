import 'package:flutter/material.dart';
import 'package:url_shortener_client/url_shortener_client.dart';

import '../services/links_repository.dart';
import '../theme/app_theme.dart';

class LinksHomeScreen extends StatefulWidget {
  final LinksRepository repository;
  const LinksHomeScreen({super.key, required this.repository});

  @override
  State<LinksHomeScreen> createState() => _LinksHomeScreenState();
}

class _LinksHomeScreenState extends State<LinksHomeScreen> {
  List<ShortLink> _links = [];
  bool _loading = true;
  final _urlCtrl = TextEditingController();
  final _slugCtrl = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    _slugCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final links = await widget.repository.listLinks();
      if (mounted) {
        setState(() {
          _links = links;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _create() async {
    setState(() => _error = null);
    try {
      await widget.repository.createLink(
        _urlCtrl.text,
        customSlug: _slugCtrl.text.trim().isEmpty ? null : _slugCtrl.text.trim(),
      );
      _urlCtrl.clear();
      _slugCtrl.clear();
      await _load();
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Short Links'),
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
          : Center(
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
                            const Text('Create Short Link', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 10),
                            if (_error != null) ...[
                              Text(_error!, style: const TextStyle(color: AppColors.danger)),
                              const SizedBox(height: 8),
                            ],
                            TextField(
                              controller: _urlCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Target URL (https://...)',
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: _slugCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Custom Slug (optional)',
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(onPressed: _create, child: const Text('Shorten URL')),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_links.isEmpty)
                      const Center(
                        child: Text('No short links yet.', style: TextStyle(color: AppColors.greyText)),
                      )
                    else
                      ..._links.map((l) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Card(
                              child: ListTile(
                                title: Text('/r/${l.slug}', style: const TextStyle(fontWeight: FontWeight.w600)),
                                subtitle: Text('${l.targetUrl} • ${l.isActive ? 'Active' : 'Disabled'}'),
                                trailing: const Icon(Icons.bar_chart_outlined, color: AppColors.accent),
                                onTap: () async {
                                  await Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => LinkStatsScreen(
                                        repository: widget.repository,
                                        link: l,
                                      ),
                                    ),
                                  );
                                  await _load();
                                },
                              ),
                            ),
                          )),
                  ],
                ),
              ),
            ),
    );
  }
}

class LinkStatsScreen extends StatefulWidget {
  final LinksRepository repository;
  final ShortLink link;
  const LinkStatsScreen({super.key, required this.repository, required this.link});

  @override
  State<LinkStatsScreen> createState() => _LinkStatsScreenState();
}

class _LinkStatsScreenState extends State<LinkStatsScreen> {
  LinkStats? _stats;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await widget.repository.getStats(widget.link.id!);
    if (mounted) setState(() => _stats = s);
  }

  @override
  Widget build(BuildContext context) {
    final s = _stats;
    final maxCount = s == null || s.dailyCounts.isEmpty
        ? 1
        : s.dailyCounts.map((d) => d.count).reduce((a, b) => a > b ? a : b);

    return Scaffold(
      appBar: AppBar(
        title: Text('/r/${widget.link.slug}'),
        actions: [
          if (s?.link.isActive == true)
            TextButton(
              onPressed: () async {
                await widget.repository.disableLink(widget.link.id!);
                await _load();
              },
              child: const Text('Disable', style: TextStyle(color: AppColors.danger)),
            ),
        ],
      ),
      body: s == null
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Text('Total Clicks: ${s.totalClicks}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    Text('Target: ${s.link.targetUrl}', style: const TextStyle(color: AppColors.greyText)),
                    const SizedBox(height: 16),
                    const Text('Clicks Per Day', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    if (s.dailyCounts.isEmpty)
                      const Text('No clicks recorded yet.', style: TextStyle(color: AppColors.greyText))
                    else
                      ...s.dailyCounts.map((d) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${d.dateYmd}: ${d.count}'),
                                const SizedBox(height: 4),
                                LinearProgressIndicator(
                                  value: d.count / maxCount,
                                  minHeight: 8,
                                  backgroundColor: AppColors.surfaceLight,
                                  color: AppColors.accent,
                                ),
                              ],
                            ),
                          )),
                  ],
                ),
              ),
            ),
    );
  }
}
