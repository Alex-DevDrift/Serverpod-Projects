import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:secure_file_vault_client/secure_file_vault_client.dart';

import '../services/vault_repository.dart';
import '../theme/app_theme.dart';

class VaultHomeScreen extends StatefulWidget {
  final VaultRepository repository;
  const VaultHomeScreen({super.key, required this.repository});

  @override
  State<VaultHomeScreen> createState() => _VaultHomeScreenState();
}

class _VaultHomeScreenState extends State<VaultHomeScreen> {
  List<VaultFile> _files = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final files = await widget.repository.listFiles();
      if (mounted) {
        setState(() {
          _files = files;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _uploadTextDialog() async {
    final nameCtrl = TextEditingController(text: 'note.txt');
    final bodyCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text('Upload Text File'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'File Name')),
            const SizedBox(height: 10),
            TextField(controller: bodyCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'Content')),
          ],
        ),
        actions: [
          OutlinedButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final bytes = ByteData.sublistView(
                Uint8List.fromList(bodyCtrl.text.codeUnits),
              );
              await widget.repository.uploadFile(nameCtrl.text, 'text/plain', bytes);
              if (ctx.mounted) Navigator.pop(ctx);
              await _load();
            },
            child: const Text('Upload'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Files'),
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
          : _files.isEmpty
              ? const Center(
                  child: Text('No files uploaded yet.', style: TextStyle(color: AppColors.greyText)),
                )
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                      itemCount: _files.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final f = _files[index];
                        return Card(
                          child: ListTile(
                            title: Text(f.fileName, style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text('${f.mimeType} • ${f.sizeBytes} bytes'),
                            trailing: const Icon(Icons.share_outlined, color: AppColors.accent),
                            onTap: () async {
                              await Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => FileShareAuditScreen(
                                    repository: widget.repository,
                                    file: f,
                                  ),
                                ),
                              );
                              await _load();
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        elevation: 0,
        onPressed: _uploadTextDialog,
        icon: const Icon(Icons.upload_file),
        label: const Text('Upload'),
      ),
    );
  }
}

class FileShareAuditScreen extends StatefulWidget {
  final VaultRepository repository;
  final VaultFile file;
  const FileShareAuditScreen({super.key, required this.repository, required this.file});

  @override
  State<FileShareAuditScreen> createState() => _FileShareAuditScreenState();
}

class _FileShareAuditScreenState extends State<FileShareAuditScreen> {
  List<ShareLink> _links = [];
  List<AccessLog> _logs = [];
  String? _latestRawToken;
  int _expiryHours = 24;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final links = await widget.repository.listShareLinks(widget.file.id!);
    final logs = await widget.repository.auditLogs(widget.file.id!);
    if (mounted) {
      setState(() {
        _links = links;
        _logs = logs;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.file.fileName)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Row(
                children: [
                  DropdownButton<int>(
                    value: _expiryHours,
                    items: const [
                      DropdownMenuItem(value: 1, child: Text('1 Hour')),
                      DropdownMenuItem(value: 24, child: Text('1 Day')),
                      DropdownMenuItem(value: 168, child: Text('7 Days')),
                    ],
                    onChanged: (v) => setState(() => _expiryHours = v ?? 24),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () async {
                      final created = await widget.repository.createShareLink(
                        widget.file.id!,
                        _expiryHours,
                      );
                      setState(() => _latestRawToken = created.rawToken);
                      await _load();
                    },
                    child: const Text('Create Share Link'),
                  ),
                ],
              ),
              if (_latestRawToken != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.accent),
                  ),
                  child: SelectableText('Share path: /share/$_latestRawToken'),
                ),
              ],
              const SizedBox(height: 16),
              const Text('Share Links', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ..._links.map((l) => ListTile(
                    title: Text('Expires: ${l.expiresAt.toLocal()}'),
                    subtitle: Text(l.revokedAt != null ? 'Revoked' : 'Active'),
                    trailing: l.revokedAt == null
                        ? TextButton(
                            onPressed: () async {
                              await widget.repository.revokeShareLink(l.id!);
                              await _load();
                            },
                            child: const Text('Revoke', style: TextStyle(color: AppColors.danger)),
                          )
                        : null,
                  )),
              const SizedBox(height: 16),
              const Text('Access Audit Log', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              if (_logs.isEmpty)
                const Text('No downloads recorded yet.', style: TextStyle(color: AppColors.greyText))
              else
                ..._logs.map((log) => ListTile(
                      dense: true,
                      title: Text(log.accessorLabel),
                      subtitle: Text('${log.accessedAt.toLocal()}'),
                    )),
            ],
          ),
        ),
      ),
    );
  }
}
