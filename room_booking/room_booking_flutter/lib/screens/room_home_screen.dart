import 'package:flutter/material.dart';
import 'package:room_booking_client/room_booking_client.dart';

import '../services/room_repository.dart';
import '../theme/app_theme.dart';

class RoomHomeScreen extends StatefulWidget {
  const RoomHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final RoomRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<RoomHomeScreen> createState() => _RoomHomeScreenState();
}

class _RoomHomeScreenState extends State<RoomHomeScreen> {
  bool _loading = true;
  List<Room> _rooms = const [];
  List<RoomBooking> _bookings = const [];
  final _purposeController = TextEditingController(text: 'Study Group');

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _purposeController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final rooms = await widget.repository.listRooms();
    final bookings = await widget.repository.myBookings();
    if (!mounted) return;
    setState(() {
      _rooms = rooms;
      _bookings = bookings;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Room Booking'),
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
                      controller: _purposeController,
                      decoration: const InputDecoration(labelText: 'Purpose'),
                    ),
                    const SizedBox(height: 16),
                    ..._rooms.map(
                      (r) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text('${r.name} (Cap: ${r.capacity})'),
                            subtitle: Text(
                              r.requiresApproval ? 'Approval required' : 'Instant booking',
                            ),
                            trailing: ElevatedButton(
                              onPressed: () async {
                                final now = DateTime.now().toUtc();
                                await widget.repository.bookRoom(
                                  roomId: r.id!,
                                  purpose: _purposeController.text.trim(),
                                  startAt: now,
                                  endAt: now.add(const Duration(hours: 1)),
                                );
                                await _loadAll();
                              },
                              child: const Text('Book 1h'),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'My Bookings',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    ..._bookings.map(
                      (b) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text('${b.roomName} • ${b.purpose}'),
                            subtitle: Text(b.status.toUpperCase()),
                            trailing: b.status != 'cancelled'
                                ? OutlinedButton(
                                    onPressed: () async {
                                      await widget.repository.cancelBooking(b.id!);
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
