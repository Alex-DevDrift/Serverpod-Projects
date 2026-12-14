import 'package:flutter/material.dart';
import 'package:helpdesk_tickets_client/helpdesk_tickets_client.dart';

import '../services/tickets_repository.dart';
import '../theme/app_theme.dart';

class TicketsHomeScreen extends StatefulWidget {
  final TicketsRepository repository;
  const TicketsHomeScreen({super.key, required this.repository});

  @override
  State<TicketsHomeScreen> createState() => _TicketsHomeScreenState();
}

class _TicketsHomeScreenState extends State<TicketsHomeScreen> {
  UserProfile? _profile;
  List<Ticket> _tickets = [];
  String? _statusFilter;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final profile = await widget.repository.getProfile();
      final tickets = await widget.repository.listTickets(status: _statusFilter);
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _tickets = tickets;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAgent = _profile?.role == 'agent' || _profile?.role == 'admin';
    return Scaffold(
      appBar: AppBar(
        title: Text(isAgent ? 'Agent Queue' : 'My Tickets'),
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
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          DropdownButton<String?>(
                            value: _statusFilter,
                            hint: const Text('All Statuses'),
                            items: const [
                              DropdownMenuItem(value: null, child: Text('All Statuses')),
                              DropdownMenuItem(value: 'open', child: Text('Open')),
                              DropdownMenuItem(value: 'inProgress', child: Text('In Progress')),
                              DropdownMenuItem(value: 'resolved', child: Text('Resolved')),
                              DropdownMenuItem(value: 'closed', child: Text('Closed')),
                            ],
                            onChanged: (v) {
                              _statusFilter = v;
                              _load();
                            },
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: _tickets.isEmpty
                          ? const Center(
                              child: Text('No tickets found.', style: TextStyle(color: AppColors.greyText)),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                              itemCount: _tickets.length,
                              separatorBuilder: (_, __) => const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final t = _tickets[index];
                                return Card(
                                  child: ListTile(
                                    title: Text(t.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                                    subtitle: Text('${t.category} • Priority: ${t.priority}'),
                                    trailing: Text(
                                      t.status,
                                      style: const TextStyle(
                                        color: AppColors.accent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    onTap: () async {
                                      await Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) => TicketDetailScreen(
                                            repository: widget.repository,
                                            ticketId: t.id!,
                                            isAgent: isAgent,
                                          ),
                                        ),
                                      );
                                      await _load();
                                    },
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        elevation: 0,
        onPressed: () async {
          final created = await Navigator.of(context).push<bool>(
            MaterialPageRoute(
              builder: (_) => NewTicketScreen(repository: widget.repository),
            ),
          );
          if (created == true) await _load();
        },
        icon: const Icon(Icons.add),
        label: const Text('New Ticket'),
      ),
    );
  }
}

class NewTicketScreen extends StatefulWidget {
  final TicketsRepository repository;
  const NewTicketScreen({super.key, required this.repository});

  @override
  State<NewTicketScreen> createState() => _NewTicketScreenState();
}

class _NewTicketScreenState extends State<NewTicketScreen> {
  String _category = 'IT';
  String _priority = 'medium';
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Ticket')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: const ['IT', 'Facilities', 'Admin', 'Other']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _category = v ?? 'IT'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _priority,
                decoration: const InputDecoration(labelText: 'Priority'),
                items: const ['low', 'medium', 'high']
                    .map((p) => DropdownMenuItem(value: p, child: Text(p.toUpperCase())))
                    .toList(),
                onChanged: (v) => setState(() => _priority = v ?? 'medium'),
              ),
              const SizedBox(height: 12),
              TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Title')),
              const SizedBox(height: 12),
              TextField(controller: _descCtrl, maxLines: 4, decoration: const InputDecoration(labelText: 'Description')),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saving
                    ? null
                    : () async {
                        setState(() => _saving = true);
                        await widget.repository.createTicket(
                          _category,
                          _priority,
                          _titleCtrl.text,
                          _descCtrl.text,
                        );
                        if (context.mounted) Navigator.pop(context, true);
                      },
                child: const Text('Submit Ticket'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TicketDetailScreen extends StatefulWidget {
  final TicketsRepository repository;
  final int ticketId;
  final bool isAgent;
  const TicketDetailScreen({
    super.key,
    required this.repository,
    required this.ticketId,
    required this.isAgent,
  });

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  TicketDetail? _detail;
  final _commentCtrl = TextEditingController();
  bool _isInternal = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final d = await widget.repository.getDetail(widget.ticketId);
    if (mounted) setState(() => _detail = d);
  }

  @override
  Widget build(BuildContext context) {
    final d = _detail;
    return Scaffold(
      appBar: AppBar(title: Text(d?.ticket.title ?? 'Ticket #${widget.ticketId}')),
      body: d == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text('Status: ${d.ticket.status} • Priority: ${d.ticket.priority}', style: const TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          Text(d.ticket.description),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: d.comments.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final c = d.comments[index];
                      return Card(
                        color: c.isInternal ? AppColors.surfaceLight : AppColors.background,
                        child: ListTile(
                          title: Text(c.body),
                          subtitle: Text(c.isInternal ? 'Internal Note' : 'Comment'),
                        ),
                      );
                    },
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      if (widget.isAgent)
                        CheckboxListTile(
                          value: _isInternal,
                          onChanged: (v) => setState(() => _isInternal = v ?? false),
                          title: const Text('Internal note (agents only)'),
                          controlAffinity: ListTileControlAffinity.leading,
                        ),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _commentCtrl,
                              decoration: const InputDecoration(labelText: 'Add comment'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () async {
                              if (_commentCtrl.text.trim().isEmpty) return;
                              await widget.repository.comment(
                                widget.ticketId,
                                _commentCtrl.text,
                                isInternal: _isInternal,
                              );
                              _commentCtrl.clear();
                              await _load();
                            },
                            child: const Text('Send'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
