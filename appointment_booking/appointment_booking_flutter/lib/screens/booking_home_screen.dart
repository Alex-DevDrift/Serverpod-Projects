import 'package:appointment_booking_client/appointment_booking_client.dart';
import 'package:flutter/material.dart';

import '../services/booking_repository.dart';
import '../theme/app_theme.dart';

String formatDateYmd(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String formatLocalHm(DateTime utc) {
  final local = utc.toLocal();
  return '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
}

class BookingHomeScreen extends StatefulWidget {
  final BookingRepository repository;
  const BookingHomeScreen({super.key, required this.repository});

  @override
  State<BookingHomeScreen> createState() => _BookingHomeScreenState();
}

class _BookingHomeScreenState extends State<BookingHomeScreen> {
  int _tab = 0;
  List<Provider> _providers = [];
  List<Appointment> _myAppointments = [];
  List<Appointment> _providerSchedule = [];
  List<AppointmentReminder> _reminders = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final providers = await widget.repository.listProviders();
      final mine = await widget.repository.myAppointments();
      final sched = await widget.repository.providerSchedule();
      final rems = await widget.repository.listReminders();
      if (!mounted) return;
      setState(() {
        _providers = providers;
        _myAppointments = mine;
        _providerSchedule = sched;
        _reminders = rems;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['Providers', 'My Appointments', 'Provider Schedule'];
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
                _buildProvidersTab(),
                _buildMyAppointmentsTab(),
                _buildProviderScheduleTab(),
              ],
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.medical_services_outlined), label: 'Providers'),
          NavigationDestination(icon: Icon(Icons.calendar_today_outlined), label: 'My Bookings'),
          NavigationDestination(icon: Icon(Icons.schedule_outlined), label: 'Provider'),
        ],
      ),
    );
  }

  Widget _buildProvidersTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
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
            if (_providers.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 64),
                child: Center(
                  child: Text('No providers available yet.', style: TextStyle(color: AppColors.greyText)),
                ),
              )
            else
              ..._providers.map((p) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        title: Text(p.displayName, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text('${p.specialty} • ${p.locationZone}'),
                        trailing: ElevatedButton(
                          onPressed: () async {
                            await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ProviderSlotsScreen(
                                  repository: widget.repository,
                                  provider: p,
                                ),
                              ),
                            );
                            await _load();
                          },
                          child: const Text('View Slots'),
                        ),
                      ),
                    ),
                  )),
          ],
        ),
      ),
    );
  }

  Widget _buildMyAppointmentsTab() {
    if (_myAppointments.isEmpty) {
      return const Center(
        child: Text('No appointments booked.', style: TextStyle(color: AppColors.greyText)),
      );
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _myAppointments.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final a = _myAppointments[index];
            return Card(
              child: ListTile(
                title: Text('${formatDateYmd(a.startsAt.toLocal())} ${formatLocalHm(a.startsAt)} - ${formatLocalHm(a.endsAt)}'),
                subtitle: Text('Status: ${a.status}'),
                trailing: a.status == 'booked'
                    ? OutlinedButton(
                        onPressed: () async {
                          await widget.repository.cancel(a.id!);
                          await _load();
                        },
                        child: const Text('Cancel', style: TextStyle(color: AppColors.danger)),
                      )
                    : null,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProviderScheduleTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (_providerSchedule.isEmpty)
              const Text('No scheduled appointments.', style: TextStyle(color: AppColors.greyText))
            else
              ..._providerSchedule.map((a) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        title: Text('${formatDateYmd(a.startsAt.toLocal())} ${formatLocalHm(a.startsAt)}'),
                        subtitle: Text('User: ${a.userId} • ${a.status}'),
                      ),
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}

class ProviderSlotsScreen extends StatefulWidget {
  final BookingRepository repository;
  final Provider provider;
  const ProviderSlotsScreen({
    super.key,
    required this.repository,
    required this.provider,
  });

  @override
  State<ProviderSlotsScreen> createState() => _ProviderSlotsScreenState();
}

class _ProviderSlotsScreenState extends State<ProviderSlotsScreen> {
  late String _dateYmd;
  List<TimeSlot> _slots = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _dateYmd = formatDateYmd(DateTime.now().toUtc().add(const Duration(days: 1)));
    _loadSlots();
  }

  Future<void> _loadSlots() async {
    setState(() => _loading = true);
    final slots = await widget.repository.slots(widget.provider.id!, _dateYmd);
    if (mounted) {
      setState(() {
        _slots = slots;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.provider.displayName)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text('Date: $_dateYmd (local times shown)', style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    if (_slots.isEmpty)
                      const Text('No slots published for this date.', style: TextStyle(color: AppColors.greyText))
                    else
                      ..._slots.map((s) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Card(
                              child: ListTile(
                                title: Text('${formatLocalHm(s.startsAt)} - ${formatLocalHm(s.endsAt)}'),
                                trailing: s.available
                                    ? ElevatedButton(
                                        onPressed: () async {
                                          await widget.repository.book(
                                            widget.provider.id!,
                                            s.startsAt,
                                            s.endsAt,
                                          );
                                          if (context.mounted) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text('Appointment booked!')),
                                            );
                                            Navigator.pop(context);
                                          }
                                        },
                                        child: const Text('Book'),
                                      )
                                    : const Text('Unavailable', style: TextStyle(color: AppColors.greyText)),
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
