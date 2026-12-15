import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invoice_maker/screens/invoice_home_screen.dart';
import 'package:invoice_maker/services/invoice_repository.dart';
import 'package:invoice_maker/theme/app_theme.dart';
import 'package:invoice_maker_client/invoice_maker_client.dart';

class _FakeInvoiceRepository implements InvoiceRepository {
  final List<ClientRecord> _clients = [];
  final List<Invoice> _invoices = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<ClientRecord> createClient({
    required String name,
    required String email,
    required String address,
  }) async {
    final c = ClientRecord(
      id: _clients.length + 1,
      ownerId: _userId,
      name: name,
      email: email,
      address: address,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _clients.add(c);
    return c;
  }

  @override
  Future<List<ClientRecord>> listClients() async => List.of(_clients);

  @override
  Future<Invoice> createInvoice({
    required int clientId,
    required String invoiceNumber,
    required int taxRatePercent,
    required List<InvoiceItem> items,
  }) async {
    final sub = items.fold<int>(
      0,
      (s, i) => s + (i.quantity * i.unitPriceCents),
    );
    final tax = (sub * taxRatePercent + 50) ~/ 100;
    final inv = Invoice(
      id: _invoices.length + 1,
      ownerId: _userId,
      clientId: clientId,
      invoiceNumber: invoiceNumber,
      clientName: _clients.firstWhere((c) => c.id == clientId).name,
      status: 'draft',
      taxRatePercent: taxRatePercent,
      subtotalCents: sub,
      taxCents: tax,
      totalCents: sub + tax,
      dueAt: DateTime.utc(2026, 1, 15),
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );
    _invoices.add(inv);
    return inv;
  }

  @override
  Future<List<Invoice>> listInvoices() async => List.of(_invoices);

  @override
  Future<Invoice> updateStatus({
    required int invoiceId,
    required String status,
  }) async {
    final idx = _invoices.indexWhere((i) => i.id == invoiceId);
    _invoices[idx] = _invoices[idx].copyWith(status: status);
    return _invoices[idx];
  }

  @override
  Future<ByteData> exportPdf(int invoiceId) async => ByteData(0);
}

void main() {
  testWidgets('Create invoice and mark paid', (tester) async {
    final repo = _FakeInvoiceRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: InvoiceHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Client name'),
      'Acme Studio',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Line item description'),
      'Consulting',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Create Invoice'));
    await tester.pumpAndSettle();

    expect(find.text('INV-1001 • Acme Studio'), findsOneWidget);
    expect(find.textContaining('Total: 55.00'), findsOneWidget);

    await tester.tap(find.text('Mark Paid'));
    await tester.pumpAndSettle();
    expect(find.text('PAID'), findsOneWidget);
  });
}
