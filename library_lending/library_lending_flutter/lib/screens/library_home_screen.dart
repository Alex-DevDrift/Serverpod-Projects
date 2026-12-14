import 'package:flutter/material.dart';
import 'package:library_lending_client/library_lending_client.dart';

import '../services/library_repository.dart';
import '../theme/app_theme.dart';

class LibraryHomeScreen extends StatefulWidget {
  final LibraryRepository repository;
  const LibraryHomeScreen({super.key, required this.repository});

  @override
  State<LibraryHomeScreen> createState() => _LibraryHomeScreenState();
}

class _LibraryHomeScreenState extends State<LibraryHomeScreen> {
  int _tab = 0;
  UserProfile? _profile;
  List<ItemAvailability> _items = [];
  List<Loan> _myLoans = [];
  List<Loan> _overdue = [];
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
      final items = await widget.repository.listItems(search: _searchCtrl.text);
      final loans = await widget.repository.myLoans();
      final overdue = (profile.role == 'librarian' || profile.role == 'admin')
          ? await widget.repository.overdueLoans()
          : <Loan>[];
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _items = items;
        _myLoans = loans;
        _overdue = overdue;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLibrarian =
        _profile?.role == 'librarian' || _profile?.role == 'admin';
    final titles = ['Catalogue', 'My Borrowings', 'Librarian Desk'];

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
                _buildCatalogueTab(),
                _buildMyLoansTab(),
                _buildLibrarianTab(isLibrarian),
              ],
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Catalogue'),
          NavigationDestination(icon: Icon(Icons.assignment_outlined), label: 'My Loans'),
          NavigationDestination(icon: Icon(Icons.admin_panel_settings_outlined), label: 'Desk'),
        ],
      ),
    );
  }

  Widget _buildCatalogueTab() {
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
                      decoration: const InputDecoration(labelText: 'Search catalogue'),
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
              child: _items.isEmpty
                  ? const Center(
                      child: Text('No items in catalogue.', style: TextStyle(color: AppColors.greyText)),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: _items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final entry = _items[index];
                        return Card(
                          child: ListTile(
                            title: Text(entry.item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text('${entry.item.category} • ${entry.item.description}'),
                            trailing: Text(
                              '${entry.availableCopies}/${entry.item.totalCopies} avail',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: entry.availableCopies > 0 ? AppColors.accent : AppColors.danger,
                              ),
                            ),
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

  Widget _buildMyLoansTab() {
    if (_myLoans.isEmpty) {
      return const Center(
        child: Text('No borrowing history yet.', style: TextStyle(color: AppColors.greyText)),
      );
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _myLoans.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final l = _myLoans[index];
            final status = l.returnedAt != null
                ? 'Returned'
                : l.isOverdue
                    ? 'Overdue'
                    : 'Active';
            return Card(
              child: ListTile(
                title: Text('Item #${l.itemId}'),
                subtitle: Text('Due: ${l.dueAt.toLocal().toString().substring(0, 16)}'),
                trailing: Text(
                  status,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: l.isOverdue ? AppColors.danger : AppColors.accent,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLibrarianTab(bool isLibrarian) {
    if (!isLibrarian) {
      return const Center(
        child: Text('Librarian or admin role required.', style: TextStyle(color: AppColors.greyText)),
      );
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Overdue Loans', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            if (_overdue.isEmpty)
              const Text('No overdue loans.', style: TextStyle(color: AppColors.greyText))
            else
              ..._overdue.map((l) => Card(
                    child: ListTile(
                      title: Text('Item #${l.itemId} • Member: ${l.memberId}'),
                      subtitle: Text('Due: ${l.dueAt.toLocal()}'),
                      trailing: ElevatedButton(
                        onPressed: () async {
                          await widget.repository.returnLoan(l.id!);
                          await _load();
                        },
                        child: const Text('Return'),
                      ),
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}
