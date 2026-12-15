import 'package:flutter/material.dart';
import 'package:timetable_planner_client/timetable_planner_client.dart';

import '../services/timetable_repository.dart';
import '../theme/app_theme.dart';

class TimetableHomeScreen extends StatefulWidget {
  const TimetableHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
    this.initialDayOfWeek,
  });

  final TimetableRepository repository;
  final VoidCallback? onSignOut;
  final int? initialDayOfWeek;

  @override
  State<TimetableHomeScreen> createState() => _TimetableHomeScreenState();
}

class _TimetableHomeScreenState extends State<TimetableHomeScreen> {
  static const List<String> _dayNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  int _tabIndex = 0;
  bool _loading = true;
  String? _error;
  String? _overlapWarning;

  Timetable? _timetable;
  List<TimetableEntry> _week = const [];
  List<TimetableEntry> _today = const [];
  List<TimetableEntry> _reminders = const [];

  late int _selectedDay;
  int _startHour = 9;
  int _endHour = 10;
  bool _allowOverlap = false;

  final _subjectController = TextEditingController();
  final _locationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedDay = widget.initialDayOfWeek ?? DateTime.now().weekday;
    _loadAll();
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final table = await widget.repository.getOrCreateDefaultTimetable();
      final id = table.id!;
      final week = await widget.repository.listWeek(id);
      final today = await widget.repository.listToday(
        id,
        dayOfWeek: _selectedDay,
      );
      final reminders = await widget.repository.listDueReminders(id);
      if (!mounted) return;
      setState(() {
        _timetable = table;
        _week = week;
        _today = today;
        _reminders = reminders;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _addClass() async {
    final table = _timetable;
    if (table?.id == null) return;
    final subject = _subjectController.text.trim();
    if (subject.isEmpty) {
      _showSnack('Subject name is required.', isError: true);
      return;
    }

    try {
      final res = await widget.repository.addEntry(
        timetableId: table!.id!,
        subject: subject,
        location: _locationController.text.trim(),
        dayOfWeek: _selectedDay,
        startMinutes: _startHour * 60,
        endMinutes: _endHour * 60,
        reminderMinutesBefore: 15,
        allowOverlap: _allowOverlap,
      );
      _subjectController.clear();
      _locationController.clear();
      setState(() {
        _overlapWarning = res.hasOverlap
            ? 'Added with overlap warning: ${res.overlappingSubjects.join(', ')}'
            : null;
      });
      await _loadAll();
    } catch (e) {
      setState(() => _overlapWarning = e.toString());
    }
  }

  Future<void> _deleteEntry(TimetableEntry entry) async {
    if (entry.id == null) return;
    await widget.repository.deleteEntry(entry.id!);
    await _loadAll();
  }

  void _showSnack(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? AppTheme.danger : AppTheme.accent,
      ),
    );
  }

  String _formatMinutes(int minutes) {
    final h = (minutes ~/ 60).toString().padLeft(2, '0');
    final m = (minutes % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_timetable?.title ?? 'Timetable Planner'),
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
          : _error != null
              ? Center(child: Text(_error!))
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 880),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: IndexedStack(
                        index: _tabIndex,
                        children: [
                          _buildTodayTab(),
                          _buildWeekTab(),
                          _buildAddTab(),
                          _buildRemindersTab(),
                        ],
                      ),
                    ),
                  ),
                ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppTheme.border)),
        ),
        child: NavigationBar(
          backgroundColor: AppTheme.background,
          indicatorColor: AppTheme.surfaceMuted,
          selectedIndex: _tabIndex,
          onDestinationSelected: (i) => setState(() => _tabIndex = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.today), label: 'Today'),
            NavigationDestination(
              icon: Icon(Icons.calendar_view_week),
              label: 'Week',
            ),
            NavigationDestination(icon: Icon(Icons.add), label: 'Add Class'),
            NavigationDestination(
              icon: Icon(Icons.notifications_none),
              label: 'Reminders',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTodayTab() {
    if (_today.isEmpty) {
      return Center(
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'No classes scheduled for ${_dayNames[_selectedDay - 1]}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => setState(() => _tabIndex = 2),
                  child: const Text('Add Class'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: _today.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _entryCard(_today[index]),
    );
  }

  Widget _buildWeekTab() {
    if (_week.isEmpty) {
      return const Center(
        child: Text(
          'Your weekly timetable is empty.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      );
    }
    return ListView.separated(
      itemCount: _week.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _entryCard(_week[index]),
    );
  }

  Widget _entryCard(TimetableEntry e) {
    final dayLabel = _dayNames[(e.dayOfWeek - 1).clamp(0, 6)];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    e.subject,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$dayLabel • ${_formatMinutes(e.startMinutes)} - ${_formatMinutes(e.endMinutes)} • ${e.location}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Delete class',
              onPressed: () => _deleteEntry(e),
              icon: const Icon(Icons.delete_outline, color: AppTheme.danger),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddTab() {
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Add Recurring Class / Event',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                if (_overlapWarning != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.warning),
                    ),
                    child: Text(
                      _overlapWarning!,
                      style: const TextStyle(color: AppTheme.warning),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                TextField(
                  controller: _subjectController,
                  decoration: const InputDecoration(labelText: 'Subject'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _locationController,
                  decoration: const InputDecoration(labelText: 'Room / Zone'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  initialValue: _selectedDay,
                  decoration: const InputDecoration(labelText: 'Day of week'),
                  items: List.generate(
                    7,
                    (i) => DropdownMenuItem(
                      value: i + 1,
                      child: Text(_dayNames[i]),
                    ),
                  ),
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedDay = v);
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        initialValue: _startHour,
                        decoration: const InputDecoration(
                          labelText: 'Start hour',
                        ),
                        items: List.generate(
                          15,
                          (i) => DropdownMenuItem(
                            value: i + 7,
                            child: Text('${(i + 7).toString().padLeft(2, '0')}:00'),
                          ),
                        ),
                        onChanged: (v) {
                          if (v != null) setState(() => _startHour = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        initialValue: _endHour,
                        decoration: const InputDecoration(labelText: 'End hour'),
                        items: List.generate(
                          15,
                          (i) => DropdownMenuItem(
                            value: i + 8,
                            child: Text('${(i + 8).toString().padLeft(2, '0')}:00'),
                          ),
                        ),
                        onChanged: (v) {
                          if (v != null) setState(() => _endHour = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Allow overlapping slot with warning'),
                  value: _allowOverlap,
                  onChanged: (v) => setState(() => _allowOverlap = v),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _addClass,
                  child: const Text('Save Class'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRemindersTab() {
    if (_reminders.isEmpty) {
      return const Center(
        child: Text(
          'No fired reminders yet.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      );
    }
    return ListView.separated(
      itemCount: _reminders.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _entryCard(_reminders[index]),
    );
  }
}
