import 'package:club_events_client/club_events_client.dart';
import 'package:flutter/material.dart';

import '../services/events_repository.dart';
import '../theme/app_theme.dart';

class EventsHomeScreen extends StatefulWidget {
  final EventsRepository repository;
  const EventsHomeScreen({super.key, required this.repository});

  @override
  State<EventsHomeScreen> createState() => _EventsHomeScreenState();
}

class _EventsHomeScreenState extends State<EventsHomeScreen> {
  int _tab = 0;
  UserProfile? _profile;
  List<EventSummary> _upcoming = [];
  List<EventSummary> _myRsvps = [];
  List<EventReminder> _reminders = [];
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
      final profile = await widget.repository.getProfile();
      final upcoming = await widget.repository.listUpcoming();
      final rsvps = await widget.repository.myRsvps();
      final reminders = await widget.repository.listReminders();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _nameCtrl.text = profile.displayName;
        _upcoming = upcoming;
        _myRsvps = rsvps;
        _reminders = reminders;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isOrganiser =
        _profile?.role == 'organiser' || _profile?.role == 'admin';
    final titles = ['Upcoming Events', 'My RSVPs', 'Profile'];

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
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : IndexedStack(
              index: _tab,
              children: [
                _buildList(_upcoming, emptyText: 'No upcoming events.'),
                _buildList(_myRsvps, emptyText: 'You have no active RSVPs.'),
                _buildProfile(),
              ],
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.event_outlined), label: 'Events'),
          NavigationDestination(icon: Icon(Icons.check_circle_outline), label: 'My RSVPs'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
      floatingActionButton: (_tab == 0 && isOrganiser)
          ? FloatingActionButton.extended(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              elevation: 0,
              onPressed: () async {
                final created = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => CreateEventScreen(repository: widget.repository),
                  ),
                );
                if (created == true) await _load();
              },
              icon: const Icon(Icons.add),
              label: const Text('Create Event'),
            )
          : null,
    );
  }

  Widget _buildList(List<EventSummary> items, {required String emptyText}) {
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
                          const SizedBox(width: 8),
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
            ],
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 64),
                child: Center(
                  child: Text(emptyText, style: const TextStyle(color: AppColors.greyText)),
                ),
              )
            else
              ...items.map((s) {
                final status = s.myStatus;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      title: Text(s.event.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(
                        '${s.event.venueZone} • ${s.goingCount}/${s.event.capacity} going'
                        '${s.waitlistedCount > 0 ? ' • ${s.waitlistedCount} waitlisted' : ''}',
                      ),
                      trailing: (status == 'going' || status == 'waitlisted')
                          ? OutlinedButton(
                              onPressed: () async {
                                await widget.repository.cancelRsvp(s.event.id!);
                                await _load();
                              },
                              child: Text('Cancel ($status)'),
                            )
                          : ElevatedButton(
                              onPressed: () async {
                                await widget.repository.rsvp(s.event.id!);
                                await _load();
                              },
                              child: Text(
                                s.goingCount >= s.event.capacity ? 'Join Waitlist' : 'RSVP',
                              ),
                            ),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _buildProfile() {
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
                  Text('Role: ${_profile?.role ?? 'member'}', style: const TextStyle(fontSize: 13, color: AppColors.greyText)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(labelText: 'Display Name'),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () async {
                      await widget.repository.updateProfile(_nameCtrl.text);
                      await _load();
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

class CreateEventScreen extends StatefulWidget {
  final EventsRepository repository;
  const CreateEventScreen({super.key, required this.repository});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _zoneCtrl = TextEditingController(text: 'Main Auditorium');
  final _capCtrl = TextEditingController(text: '30');
  bool _saving = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _zoneCtrl.dispose();
    _capCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Event')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'Event Title')),
              const SizedBox(height: 12),
              TextField(controller: _descCtrl, decoration: const InputDecoration(labelText: 'Description')),
              const SizedBox(height: 12),
              TextField(controller: _zoneCtrl, decoration: const InputDecoration(labelText: 'Venue Zone')),
              const SizedBox(height: 12),
              TextField(
                controller: _capCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Capacity'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saving
                    ? null
                    : () async {
                        setState(() => _saving = true);
                        final start = DateTime.now().toUtc().add(const Duration(days: 1));
                        await widget.repository.createEvent(
                          title: _titleCtrl.text,
                          description: _descCtrl.text,
                          venueZone: _zoneCtrl.text,
                          startsAt: start,
                          endsAt: start.add(const Duration(hours: 2)),
                          capacity: int.tryParse(_capCtrl.text) ?? 10,
                        );
                        if (context.mounted) Navigator.pop(context, true);
                      },
                child: const Text('Publish Event'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
