import 'package:campus_shuttle_board_client/campus_shuttle_board_client.dart';
import 'package:flutter/material.dart';

import '../services/shuttle_repository.dart';
import '../theme/app_theme.dart';

class ShuttleHomeScreen extends StatefulWidget {
  const ShuttleHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final ShuttleRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<ShuttleHomeScreen> createState() => _ShuttleHomeScreenState();
}

class _ShuttleHomeScreenState extends State<ShuttleHomeScreen> {
  bool _loading = true;
  ShuttleOperator? _user;
  List<ShuttleBoardRow> _rows = const [];

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final user = await widget.repository.ensureUser();
    final rows = await widget.repository.listBoard();
    if (!mounted) return;
    setState(() {
      _user = user;
      _rows = rows;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isOp = _user?.role == 'operator';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Shuttle Board'),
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
                child: _rows.isEmpty
                    ? const Center(
                        child: Text(
                          'No shuttles scheduled yet.',
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: _rows.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final row = _rows[index];
                          final statusText =
                              row.status?.status.toUpperCase() ?? 'SCHEDULED';
                          return Card(
                            child: ListTile(
                              title: Text(
                                '${row.trip.departureTime} • ${row.trip.routeName}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                'To: ${row.trip.destinationStop} • $statusText',
                              ),
                              trailing: isOp
                                  ? OutlinedButton(
                                      onPressed: () async {
                                        await widget.repository.updateTripStatus(
                                          tripId: row.trip.id!,
                                          status: 'delayed',
                                          delayMinutes: 10,
                                          note: 'Delay notice',
                                        );
                                        await _loadAll();
                                      },
                                      child: const Text('Delay +10m'),
                                    )
                                  : null,
                            ),
                          );
                        },
                      ),
              ),
            ),
    );
  }
}
