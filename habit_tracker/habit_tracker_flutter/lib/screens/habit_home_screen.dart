import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../services/habit_repository.dart';
import '../theme/app_theme.dart';

String formatYmd(DateTime d) {
  final y = d.year.toString().padLeft(4, '0');
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '$y-$m-$day';
}

class HabitHomeScreen extends StatefulWidget {
  final HabitRepository repository;

  const HabitHomeScreen({super.key, required this.repository});

  @override
  State<HabitHomeScreen> createState() => _HabitHomeScreenState();
}

class _HabitHomeScreenState extends State<HabitHomeScreen> {
  int _tab = 0;
  List<HabitStreakSummary> _summaries = [];
  List<DueReminder> _reminders = [];
  UserProfile? _profile;
  bool _loading = true;
  final _nameCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final summaries = await widget.repository.listToday();
      final reminders = await widget.repository.listDueReminders();
      final profile = await widget.repository.getProfile();
      if (!mounted) return;
      setState(() {
        _summaries = summaries;
        _reminders = reminders;
        _profile = profile;
        _nameCtrl.text = profile.displayName;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  String get _todayYmd => formatYmd(DateTime.now().toUtc());

  Future<void> _toggleToday(HabitStreakSummary item) async {
    await widget.repository.checkIn(item.habit.id!, _todayYmd, !item.doneToday);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 720;
    final titles = ['Today', 'Weekly View', 'Profile'];

    final body = _loading
        ? const Center(child: CircularProgressIndicator())
        : IndexedStack(
            index: _tab,
            children: [
              _buildTodayTab(),
              _buildWeeklyTab(),
              _buildProfileTab(),
            ],
          );

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_tab]),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _load,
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
                  onDestinationSelected: (i) => setState(() => _tab = i),
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(icon: Icon(Icons.today_outlined), label: Text('Today')),
                    NavigationRailDestination(icon: Icon(Icons.calendar_view_week_outlined), label: Text('Weekly')),
                    NavigationRailDestination(icon: Icon(Icons.person_outline), label: Text('Profile')),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            )
          : body,
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (i) => setState(() => _tab = i),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.today_outlined), label: 'Today'),
                NavigationDestination(icon: Icon(Icons.calendar_view_week_outlined), label: 'Weekly'),
                NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
              ],
            ),
      floatingActionButton: _tab == 0
          ? FloatingActionButton.extended(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              elevation: 0,
              onPressed: () async {
                final created = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => CreateHabitScreen(repository: widget.repository),
                  ),
                );
                if (created == true) await _load();
              },
              icon: const Icon(Icons.add),
              label: const Text('New Habit'),
            )
          : null,
    );
  }

  Widget _buildTodayTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
          children: [
            if (_reminders.isNotEmpty) ...[
              ..._reminders.map((r) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.warning),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.notifications_active_outlined, color: AppColors.warning),
                          const SizedBox(width: 10),
                          Expanded(child: Text(r.message)),
                          TextButton(
                            onPressed: () async {
                              await widget.repository.dismissReminder(r.id!);
                              await _load();
                            },
                            child: const Text('Dismiss'),
                          ),
                        ],
                      ),
                    ),
                  )),
              const SizedBox(height: 6),
            ],
            if (_summaries.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 64),
                child: Center(
                  child: Text(
                    'No habits yet. Tap New Habit to start tracking.',
                    style: TextStyle(color: AppColors.greyText),
                  ),
                ),
              )
            else
              ..._summaries.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        onTap: () async {
                          final deleted = await Navigator.of(context).push<bool>(
                            MaterialPageRoute(
                              builder: (_) => HabitDetailScreen(
                                repository: widget.repository,
                                summary: item,
                              ),
                            ),
                          );
                          if (deleted == true) await _load();
                        },
                        leading: Checkbox(
                          value: item.doneToday,
                          activeColor: AppColors.accent,
                          onChanged: (_) => _toggleToday(item),
                        ),
                        title: Text(item.habit.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text(
                          '${item.habit.target} • Current: ${item.currentStreak}d • Best: ${item.bestStreak}d',
                          style: const TextStyle(fontSize: 13, color: AppColors.greyText),
                        ),
                        trailing: item.habit.reminderTime != null
                            ? Text(
                                item.habit.reminderTime!,
                                style: const TextStyle(fontSize: 13, color: AppColors.accent),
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

  Widget _buildWeeklyTab() {
    final now = DateTime.now().toUtc();
    final days = List.generate(7, (i) {
      final d = DateTime.utc(now.year, now.month, now.day - (6 - i));
      return formatYmd(d);
    });

    if (_summaries.isEmpty) {
      return const Center(
        child: Text('No habits to display.', style: TextStyle(color: AppColors.greyText)),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _summaries.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final s = _summaries[index];
            final doneSet = s.recentDays.where((c) => c.done).map((c) => c.date).toSet();
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.habit.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: days.map((ymd) {
                        final done = doneSet.contains(ymd);
                        return Column(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: done ? AppColors.accent : AppColors.surfaceLight,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: done ? AppColors.accent : AppColors.border,
                                ),
                              ),
                              child: done
                                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                                  : null,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              ymd.substring(8),
                              style: const TextStyle(fontSize: 11, color: AppColors.greyText),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            );
          },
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
                    controller: _nameCtrl,
                    decoration: const InputDecoration(labelText: 'Display Name'),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: () async {
                      final updated = await widget.repository.updateProfile(_nameCtrl.text);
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

class CreateHabitScreen extends StatefulWidget {
  final HabitRepository repository;
  const CreateHabitScreen({super.key, required this.repository});

  @override
  State<CreateHabitScreen> createState() => _CreateHabitScreenState();
}

class _CreateHabitScreenState extends State<CreateHabitScreen> {
  final _nameCtrl = TextEditingController();
  final _targetCtrl = TextEditingController();
  final _reminderCtrl = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _targetCtrl.dispose();
    _reminderCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.repository.createHabit(
        _nameCtrl.text,
        _targetCtrl.text,
        reminderTime: _reminderCtrl.text.trim().isEmpty ? null : _reminderCtrl.text.trim(),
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
      appBar: AppBar(title: const Text('Create Habit')),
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
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Habit Name', hintText: 'e.g. Morning Walk'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _targetCtrl,
                decoration: const InputDecoration(labelText: 'Daily Target', hintText: 'e.g. 20 minutes'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _reminderCtrl,
                decoration: const InputDecoration(
                  labelText: 'Reminder Time (HH:mm, optional)',
                  hintText: '08:30',
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saving ? null : _save,
                child: Text(_saving ? 'Saving...' : 'Create Habit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HabitDetailScreen extends StatelessWidget {
  final HabitRepository repository;
  final HabitStreakSummary summary;

  const HabitDetailScreen({
    super.key,
    required this.repository,
    required this.summary,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(summary.habit.name),
        actions: [
          IconButton(
            tooltip: 'Delete habit',
            onPressed: () async {
              await repository.deleteHabit(summary.habit.id!);
              if (context.mounted) Navigator.of(context).pop(true);
            },
            icon: const Icon(Icons.delete_outline, color: AppColors.danger),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Target: ${summary.habit.target}', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Current Streak: ${summary.currentStreak} days', style: const TextStyle(fontSize: 16, color: AppColors.accent, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text('Best Streak: ${summary.bestStreak} days', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text(
                      'Reminder: ${summary.habit.reminderTime ?? 'None'}',
                      style: const TextStyle(fontSize: 13, color: AppColors.greyText),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
