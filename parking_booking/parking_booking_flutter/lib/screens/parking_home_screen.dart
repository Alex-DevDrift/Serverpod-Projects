import 'package:flutter/material.dart';
import 'package:parking_booking_client/parking_booking_client.dart';

import '../services/parking_repository.dart';
import '../theme/app_theme.dart';

class ParkingHomeScreen extends StatefulWidget {
  const ParkingHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final ParkingRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<ParkingHomeScreen> createState() => _ParkingHomeScreenState();
}

class _ParkingHomeScreenState extends State<ParkingHomeScreen> {
  bool _loading = true;
  List<ParkingSlot> _slots = const [];
  List<Booking> _bookings = const [];
  final _plateController = TextEditingController(text: 'VEH-104');

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _plateController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final slots = await widget.repository.listSlots();
    final bookings = await widget.repository.myBookings();
    if (!mounted) return;
    setState(() {
      _slots = slots;
      _bookings = bookings;
      _loading = false;
    });
  }

  Future<void> _book(ParkingSlot slot) async {
    final now = DateTime.now().toUtc();
    await widget.repository.bookSlot(
      slotId: slot.id!,
      vehiclePlate: _plateController.text.trim(),
      startAt: now,
      endAt: now.add(const Duration(hours: 2)),
    );
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parking Booking'),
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
                    TextField(
                      controller: _plateController,
                      decoration: const InputDecoration(
                        labelText: 'Vehicle plate',
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Slots',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._slots.map(
                      (s) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text('${s.code} • ${s.zone}'),
                            trailing: ElevatedButton(
                              onPressed: () => _book(s),
                              child: const Text('Book 2h'),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'My Bookings',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._bookings.map(
                      (b) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text('${b.slotCode} • ${b.vehiclePlate}'),
                            subtitle: Text(b.status.toUpperCase()),
                            trailing: b.status == 'booked'
                                ? OutlinedButton(
                                    onPressed: () async {
                                      await widget.repository.cancelBooking(
                                        b.id!,
                                      );
                                      await _loadAll();
                                    },
                                    child: const Text('Cancel'),
                                  )
                                : null,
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
