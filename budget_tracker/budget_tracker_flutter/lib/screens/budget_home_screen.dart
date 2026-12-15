import 'package:budget_tracker_client/budget_tracker_client.dart';
import 'package:flutter/material.dart';

import '../services/budget_repository.dart';
import '../theme/app_theme.dart';

class BudgetHomeScreen extends StatefulWidget {
  const BudgetHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
    this.year = 2026,
    this.month = 12,
  });

  final BudgetRepository repository;
  final VoidCallback? onSignOut;
  final int year;
  final int month;

  @override
  State<BudgetHomeScreen> createState() => _BudgetHomeScreenState();
}

class _BudgetHomeScreenState extends State<BudgetHomeScreen> {
  bool _loading = true;
  List<Category> _categories = const [];
  List<BudgetEntry> _entries = const [];
  MonthlySummary? _summary;
  String _selectedKind = 'expense';

  final _categoryController = TextEditingController();
  final _amountCentsController = TextEditingController();
  final _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _categoryController.dispose();
    _amountCentsController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final cats = await widget.repository.listCategories();
    final entries = await widget.repository.listEntries(
      year: widget.year,
      month: widget.month,
    );
    final summary = await widget.repository.monthlySummary(
      year: widget.year,
      month: widget.month,
    );
    if (!mounted) return;
    setState(() {
      _categories = cats;
      _entries = entries;
      _summary = summary;
      _loading = false;
    });
  }

  Future<void> _addQuickEntry() async {
    final catName = _categoryController.text.trim();
    final cents = int.tryParse(_amountCentsController.text.trim()) ?? 0;
    if (catName.isEmpty || cents <= 0) return;

    var cat = _categories
        .where((c) => c.name.toLowerCase() == catName.toLowerCase())
        .firstOrNull;
    cat ??= await widget.repository.createCategory(
      name: catName,
      kind: _selectedKind,
    );

    await widget.repository.addEntry(
      categoryId: cat.id!,
      amountCents: cents,
      note: _noteController.text.trim(),
      occurredAt: DateTime.utc(widget.year, widget.month, 1),
    );
    _amountCentsController.clear();
    _noteController.clear();
    await _loadAll();
  }

  String _formatCents(int cents) {
    final sign = cents < 0 ? '-' : '';
    final abs = cents.abs();
    return '$sign${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Budget Tracker (${widget.year}-${widget.month})'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loadAll,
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
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (_summary != null) ...[
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            'Income: ${_formatCents(_summary!.totalIncomeCents)} • '
                            'Expense: ${_formatCents(_summary!.totalExpenseCents)} • '
                            'Net: ${_formatCents(_summary!.netCents)}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      if (_summary!.overBudgetCategories.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppTheme.warning),
                          ),
                          child: Text(
                            'Over budget: ${_summary!.overBudgetCategories.join(', ')}',
                            style: const TextStyle(
                              color: AppTheme.warning,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                    const SizedBox(height: 16),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Add Entry (Integer Cents)',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            SegmentedButton<String>(
                              segments: const [
                                ButtonSegment(
                                  value: 'expense',
                                  label: Text('Expense'),
                                ),
                                ButtonSegment(
                                  value: 'income',
                                  label: Text('Income'),
                                ),
                              ],
                              selected: {_selectedKind},
                              onSelectionChanged: (v) =>
                                  setState(() => _selectedKind = v.first),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _categoryController,
                              decoration: const InputDecoration(
                                labelText: 'Category',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _amountCentsController,
                              decoration: const InputDecoration(
                                labelText: 'Amount (cents/paise)',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _noteController,
                              decoration: const InputDecoration(
                                labelText: 'Note',
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _addQuickEntry,
                              child: const Text('Save Entry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._entries.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text(e.note.isEmpty ? e.kind : e.note),
                            subtitle: Text(e.kind.toUpperCase()),
                            trailing: Text(
                              _formatCents(e.amountCents),
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: e.kind == 'income'
                                    ? AppTheme.accent
                                    : AppTheme.danger,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
