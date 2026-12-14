import 'dart:async';

import 'package:attendance_checkin_client/attendance_checkin_client.dart';
import 'package:flutter/material.dart';

import '../services/attendance_repository.dart';
import '../theme/app_theme.dart';
import 'sign_in_screen.dart';

class AttendanceEntryScreen extends StatelessWidget {
  final AttendanceRepository repository;
  const AttendanceEntryScreen({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Attendance Check-In'),
          bottom: const TabBar(
            labelColor: AppColors.accent,
            indicatorColor: AppColors.accent,
            tabs: [
              Tab(text: 'Participant Check-In'),
              Tab(text: 'Organiser'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ParticipantCheckInTab(repository: repository),
            SignInScreen(child: OrganiserSessionsTab(repository: repository)),
          ],
        ),
      ),
    );
  }
}

class ParticipantCheckInTab extends StatefulWidget {
  final AttendanceRepository repository;
  const ParticipantCheckInTab({super.key, required this.repository});

  @override
  State<ParticipantCheckInTab> createState() => _ParticipantCheckInTabState();
}

class _ParticipantCheckInTabState extends State<ParticipantCheckInTab> {
  final _codeCtrl = TextEditingController();
  final _idCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  String? _status;
  bool _isError = false;

  @override
  void dispose() {
    _codeCtrl.dispose();
    _idCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _status = null;
      _isError = false;
    });
    try {
      await widget.repository.checkIn(
        _codeCtrl.text,
        _idCtrl.text,
        _nameCtrl.text,
      );
      if (mounted) {
        setState(() => _status = 'Checked in successfully.');
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _status = e.toString().replaceFirst('Exception: ', '');
          _isError = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Check In with Session Code', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _codeCtrl,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(labelText: 'Session Code'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _idCtrl,
                    decoration: const InputDecoration(labelText: 'Participant ID', hintText: 'e.g. S104'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(labelText: 'Full Name', hintText: 'Student Member 104'),
                  ),
                  if (_status != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _status!,
                      style: TextStyle(color: _isError ? AppColors.danger : AppColors.accent),
                    ),
                  ],
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: _submit, child: const Text('Check In')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OrganiserSessionsTab extends StatefulWidget {
  final AttendanceRepository repository;
  const OrganiserSessionsTab({super.key, required this.repository});

  @override
  State<OrganiserSessionsTab> createState() => _OrganiserSessionsTabState();
}

class _OrganiserSessionsTabState extends State<OrganiserSessionsTab> {
  List<AttendanceSession> _sessions = [];
  bool _loading = true;
  final _titleCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final list = await widget.repository.mySessions();
      if (mounted) {
        setState(() {
          _sessions = list;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _titleCtrl,
                        decoration: const InputDecoration(labelText: 'New Session Title'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () async {
                        if (_titleCtrl.text.trim().isEmpty) return;
                        await widget.repository.createSession(_titleCtrl.text);
                        _titleCtrl.clear();
                        await _load();
                      },
                      child: const Text('Start Session'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ..._sessions.map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      title: Text(s.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('Code: ${s.code} • ${s.status.toUpperCase()}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => LiveSessionScreen(
                            repository: widget.repository,
                            session: s,
                          ),
                        ),
                      ),
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class LiveSessionScreen extends StatefulWidget {
  final AttendanceRepository repository;
  final AttendanceSession session;
  const LiveSessionScreen({super.key, required this.repository, required this.session});

  @override
  State<LiveSessionScreen> createState() => _LiveSessionScreenState();
}

class _LiveSessionScreenState extends State<LiveSessionScreen> {
  PresentListUpdate? _update;
  StreamSubscription<PresentListUpdate>? _sub;
  String? _csvPreview;

  @override
  void initState() {
    super.initState();
    _sub = widget.repository.presentList(widget.session.id!).listen((u) {
      if (mounted) setState(() => _update = u);
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final u = _update;
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.session.title} (${widget.session.code})'),
        actions: [
          TextButton(
            onPressed: () async {
              final csv = await widget.repository.exportCsv(widget.session.id!);
              if (mounted) setState(() => _csvPreview = csv);
            },
            child: const Text('Export CSV'),
          ),
          if (u?.session.status == 'open')
            TextButton(
              onPressed: () => widget.repository.closeSession(widget.session.id!),
              child: const Text('Close', style: TextStyle(color: AppColors.danger)),
            ),
        ],
      ),
      body: u == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text('Present: ${u.checkIns.length}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                if (_csvPreview != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: SelectableText(_csvPreview!),
                  ),
                ],
                const SizedBox(height: 12),
                ...u.checkIns.map((c) => Card(
                      child: ListTile(
                        title: Text(c.participantName),
                        subtitle: Text('ID: ${c.participantId}'),
                      ),
                    )),
              ],
            ),
    );
  }
}
