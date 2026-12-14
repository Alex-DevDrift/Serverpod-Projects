import 'package:expense_splitter_client/expense_splitter_client.dart';
import 'package:flutter/material.dart';

import '../services/expense_repository.dart';
import '../theme/app_theme.dart';

String formatCents(int cents) {
  final sign = cents < 0 ? '-' : '';
  final abs = cents.abs();
  final whole = abs ~/ 100;
  final rem = (abs % 100).toString().padLeft(2, '0');
  return '$sign$whole.$rem';
}

class ExpenseHomeScreen extends StatefulWidget {
  final ExpenseRepository repository;
  const ExpenseHomeScreen({super.key, required this.repository});

  @override
  State<ExpenseHomeScreen> createState() => _ExpenseHomeScreenState();
}

class _ExpenseHomeScreenState extends State<ExpenseHomeScreen> {
  UserProfile? _profile;
  List<ExpenseGroup> _groups = [];
  bool _loading = true;
  final _inviteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _inviteCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final profile = await widget.repository.getProfile();
      final groups = await widget.repository.myGroups();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _groups = groups;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _createGroupDialog() async {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text('Create Group'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Group Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
          ],
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              await widget.repository.createGroup(nameCtrl.text, descCtrl.text);
              if (ctx.mounted) Navigator.pop(ctx);
              await _load();
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Groups'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _load,
            icon: const Icon(Icons.refresh),
          ),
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
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _inviteCtrl,
                                    decoration: const InputDecoration(
                                      labelText: 'Invite Code',
                                      hintText: 'Enter code to join group',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () async {
                                    await widget.repository.joinByInviteCode(_inviteCtrl.text);
                                    _inviteCtrl.clear();
                                    await _load();
                                  },
                                  child: const Text('Join'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: _createGroupDialog,
                              icon: const Icon(Icons.add),
                              label: const Text('Create New Group'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_groups.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.only(top: 32),
                          child: Text(
                            'No groups yet. Create or join one to split expenses.',
                            style: TextStyle(color: AppColors.greyText),
                          ),
                        ),
                      )
                    else
                      ..._groups.map((g) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Card(
                              child: ListTile(
                                title: Text(g.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                                subtitle: Text('Code: ${g.inviteCode}'),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => GroupDetailScreen(
                                      repository: widget.repository,
                                      group: g,
                                      currentUserId: _profile?.userId ?? '',
                                    ),
                                  ),
                                ),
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

class GroupDetailScreen extends StatefulWidget {
  final ExpenseRepository repository;
  final ExpenseGroup group;
  final String currentUserId;

  const GroupDetailScreen({
    super.key,
    required this.repository,
    required this.group,
    required this.currentUserId,
  });

  @override
  State<GroupDetailScreen> createState() => _GroupDetailScreenState();
}

class _GroupDetailScreenState extends State<GroupDetailScreen> {
  int _tab = 0;
  List<GroupMember> _members = [];
  List<ExpenseWithShares> _expenses = [];
  List<Settlement> _settlements = [];
  GroupBalancesSummary? _balances;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final members = await widget.repository.listMembers(widget.group.id!);
      final expenses = await widget.repository.listExpenses(widget.group.id!);
      final balances = await widget.repository.getBalances(widget.group.id!);
      final settlements = await widget.repository.listSettlements(widget.group.id!);
      if (!mounted) return;
      setState(() {
        _members = members;
        _expenses = expenses;
        _balances = balances;
        _settlements = settlements;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.group.name)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : IndexedStack(
              index: _tab,
              children: [
                _buildBalancesTab(),
                _buildHistoryTab(),
              ],
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.balance), label: 'Balances'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'History'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        elevation: 0,
        onPressed: () async {
          final added = await Navigator.of(context).push<bool>(
            MaterialPageRoute(
              builder: (_) => AddExpenseScreen(
                repository: widget.repository,
                groupId: widget.group.id!,
                members: _members,
                currentUserId: widget.currentUserId,
              ),
            ),
          );
          if (added == true) await _load();
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Expense'),
      ),
    );
  }

  Widget _buildBalancesTab() {
    final summary = _balances;
    if (summary == null) return const SizedBox.shrink();
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
          children: [
            const Text('Member Balances', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            ...summary.balances.map((b) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      title: Text(b.displayName),
                      trailing: Text(
                        formatCents(b.netCents),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: b.netCents >= 0 ? AppColors.accent : AppColors.danger,
                        ),
                      ),
                    ),
                  ),
                )),
            const SizedBox(height: 16),
            const Text('Simplified Who Pays Whom', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            if (summary.transfers.isEmpty)
              const Text('All settled up!', style: TextStyle(color: AppColors.greyText))
            else
              ...summary.transfers.map((t) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        title: Text('${t.fromName} pays ${t.toName}'),
                        subtitle: Text('Amount: ${formatCents(t.amountCents)}'),
                        trailing: t.fromUserId == widget.currentUserId
                            ? ElevatedButton(
                                onPressed: () async {
                                  await widget.repository.settle(
                                    widget.group.id!,
                                    t.toUserId,
                                    t.amountCents,
                                  );
                                  await _load();
                                },
                                child: const Text('Settle Up'),
                              )
                            : null,
                      ),
                    ),
                  )),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
          children: [
            const Text('Expenses', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            if (_expenses.isEmpty)
              const Text('No expenses recorded yet.', style: TextStyle(color: AppColors.greyText))
            else
              ..._expenses.map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        title: Text(e.expense.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text('Split: ${e.expense.splitType} • ${e.shares.length} participants'),
                        trailing: Text(
                          formatCents(e.expense.amountCents),
                          style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.accent),
                        ),
                      ),
                    ),
                  )),
            const SizedBox(height: 16),
            const Text('Settlements', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            if (_settlements.isEmpty)
              const Text('No settlements yet.', style: TextStyle(color: AppColors.greyText))
            else
              ..._settlements.map((s) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        title: Text('${s.fromUserId} -> ${s.toUserId}'),
                        trailing: Text(formatCents(s.amountCents)),
                      ),
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}

class AddExpenseScreen extends StatefulWidget {
  final ExpenseRepository repository;
  final int groupId;
  final List<GroupMember> members;
  final String currentUserId;

  const AddExpenseScreen({
    super.key,
    required this.repository,
    required this.groupId,
    required this.members,
    required this.currentUserId,
  });

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _titleCtrl = TextEditingController();
  final _centsCtrl = TextEditingController();
  String _splitType = 'equal';
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _centsCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final cents = int.tryParse(_centsCtrl.text.trim()) ?? 0;
      await widget.repository.createExpense(
        groupId: widget.groupId,
        payerId: widget.currentUserId,
        title: _titleCtrl.text,
        amountCents: cents,
        splitType: _splitType,
        participantIds: widget.members.map((m) => m.userId).toList(),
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
      appBar: AppBar(title: const Text('Add Expense')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (_error != null) ...[
                Text(_error!, style: const TextStyle(color: AppColors.danger)),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Title', hintText: 'e.g. Groceries'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _centsCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Amount (cents / paise)', hintText: '1000'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _splitType,
                decoration: const InputDecoration(labelText: 'Split Type'),
                items: const [
                  DropdownMenuItem(value: 'equal', child: Text('Equal Split')),
                ],
                onChanged: (v) => setState(() => _splitType = v ?? 'equal'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saving ? null : _save,
                child: Text(_saving ? 'Saving...' : 'Save Expense'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
