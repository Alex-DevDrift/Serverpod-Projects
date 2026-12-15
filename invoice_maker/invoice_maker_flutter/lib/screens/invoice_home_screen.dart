import 'package:flutter/material.dart';
import 'package:invoice_maker_client/invoice_maker_client.dart';

import '../services/invoice_repository.dart';
import '../theme/app_theme.dart';

class InvoiceHomeScreen extends StatefulWidget {
  const InvoiceHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final InvoiceRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<InvoiceHomeScreen> createState() => _InvoiceHomeScreenState();
}

class _InvoiceHomeScreenState extends State<InvoiceHomeScreen> {
  bool _loading = true;
  List<ClientRecord> _clients = const [];
  List<Invoice> _invoices = const [];

  final _clientNameController = TextEditingController();
  final _invoiceNumController = TextEditingController(text: 'INV-1001');
  final _itemDescController = TextEditingController();
  final _unitPriceCentsController = TextEditingController(text: '5000');
  final _taxPercentController = TextEditingController(text: '10');

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _invoiceNumController.dispose();
    _itemDescController.dispose();
    _unitPriceCentsController.dispose();
    _taxPercentController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final clients = await widget.repository.listClients();
    final invoices = await widget.repository.listInvoices();
    if (!mounted) return;
    setState(() {
      _clients = clients;
      _invoices = invoices;
      _loading = false;
    });
  }

  Future<void> _createQuickInvoice() async {
    final clientName = _clientNameController.text.trim();
    final desc = _itemDescController.text.trim();
    final priceCents = int.tryParse(_unitPriceCentsController.text.trim()) ?? 0;
    final tax = int.tryParse(_taxPercentController.text.trim()) ?? 0;
    if (clientName.isEmpty || desc.isEmpty || priceCents <= 0) return;

    var clientRec = _clients
        .where((c) => c.name.toLowerCase() == clientName.toLowerCase())
        .firstOrNull;
    clientRec ??= await widget.repository.createClient(
      name: clientName,
      email: 'billing@client.example',
      address: 'Business Address',
    );

    await widget.repository.createInvoice(
      clientId: clientRec.id!,
      invoiceNumber: _invoiceNumController.text.trim(),
      taxRatePercent: tax,
      items: [
        InvoiceItem(
          invoiceId: 0,
          ownerId: UuidValue.fromString('00000000-0000-4000-8000-000000000000'),
          description: desc,
          quantity: 1,
          unitPriceCents: priceCents,
          lineTotalCents: priceCents,
        ),
      ],
    );
    _itemDescController.clear();
    await _loadAll();
  }

  String _fmt(int cents) {
    final abs = cents.abs();
    return '${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Invoice Maker'),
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
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Create Invoice',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _clientNameController,
                              decoration: const InputDecoration(
                                labelText: 'Client name',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _invoiceNumController,
                              decoration: const InputDecoration(
                                labelText: 'Invoice number',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _itemDescController,
                              decoration: const InputDecoration(
                                labelText: 'Line item description',
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _unitPriceCentsController,
                                    decoration: const InputDecoration(
                                      labelText: 'Price (cents)',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller: _taxPercentController,
                                    decoration: const InputDecoration(
                                      labelText: 'Tax %',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _createQuickInvoice,
                              child: const Text('Create Invoice'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._invoices.map(
                      (inv) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text(
                              '${inv.invoiceNumber} • ${inv.clientName}',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text(
                              'Status: ${inv.status.toUpperCase()} • Total: ${_fmt(inv.totalCents)}',
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            trailing: inv.status != 'paid'
                                ? OutlinedButton(
                                    onPressed: () async {
                                      await widget.repository.updateStatus(
                                        invoiceId: inv.id!,
                                        status: 'paid',
                                      );
                                      await _loadAll();
                                    },
                                    child: const Text('Mark Paid'),
                                  )
                                : const Text(
                                    'PAID',
                                    style: TextStyle(
                                      color: AppTheme.accent,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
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
