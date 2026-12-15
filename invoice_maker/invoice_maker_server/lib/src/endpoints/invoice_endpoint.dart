import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class InvoiceEndpoint extends Endpoint {
  Future<ClientRecord> createClient(
    Session session, {
    required String name,
    required String email,
    required String address,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanName = name.trim();
    if (cleanName.isEmpty || cleanName.length > 100) {
      throw ArgumentError('Client name must be 1 to 100 characters.');
    }
    return ClientRecord.db.insertRow(
      session,
      ClientRecord(
        ownerId: userId,
        name: cleanName,
        email: email.trim(),
        address: address.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<ClientRecord>> listClients(Session session) async {
    final userId = requireAuthUserId(session);
    return ClientRecord.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.name.asc()],
    );
  }

  Future<Invoice> createInvoice(
    Session session, {
    required int clientId,
    required String invoiceNumber,
    required int taxRatePercent,
    required List<InvoiceItem> items,
    DateTime? dueAt,
  }) async {
    final userId = requireAuthUserId(session);
    final clientRow = await ClientRecord.db.findById(session, clientId);
    if (clientRow == null || clientRow.ownerId != userId) {
      throw Exception('Client not found.');
    }
    if (taxRatePercent < 0 || taxRatePercent > 50) {
      throw ArgumentError('Tax rate must be 0..50%.');
    }
    if (items.isEmpty) {
      throw ArgumentError('Invoice must have at least one line item.');
    }

    var subtotal = 0;
    final sanitizedItems = <InvoiceItem>[];
    for (final item in items) {
      if (item.description.trim().isEmpty ||
          item.quantity <= 0 ||
          item.unitPriceCents < 0) {
        throw ArgumentError('Invalid invoice line item.');
      }
      final lineTotal = item.quantity * item.unitPriceCents;
      subtotal += lineTotal;
      sanitizedItems.add(
        InvoiceItem(
          invoiceId: 0,
          ownerId: userId,
          description: item.description.trim(),
          quantity: item.quantity,
          unitPriceCents: item.unitPriceCents,
          lineTotalCents: lineTotal,
        ),
      );
    }

    final taxCents = (subtotal * taxRatePercent + 50) ~/ 100;
    final totalCents = subtotal + taxCents;
    final now = DateTime.now().toUtc();
    final effectiveDue = (dueAt ?? now.add(const Duration(days: 14))).toUtc();

    final created = await session.db.transaction((transaction) async {
      final inv = await Invoice.db.insertRow(
        session,
        Invoice(
          ownerId: userId,
          clientId: clientId,
          invoiceNumber: invoiceNumber.trim().isEmpty
              ? 'INV-${now.millisecondsSinceEpoch}'
              : invoiceNumber.trim(),
          clientName: clientRow.name,
          status: 'draft',
          taxRatePercent: taxRatePercent,
          subtotalCents: subtotal,
          taxCents: taxCents,
          totalCents: totalCents,
          dueAt: effectiveDue,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      for (final item in sanitizedItems) {
        await InvoiceItem.db.insertRow(
          session,
          item.copyWith(invoiceId: inv.id!),
          transaction: transaction,
        );
      }
      return inv;
    });

    return created;
  }

  Future<Invoice> updateStatus(
    Session session, {
    required int invoiceId,
    required String status,
  }) async {
    final userId = requireAuthUserId(session);
    final inv = await Invoice.db.findById(session, invoiceId);
    if (inv == null || inv.ownerId != userId) {
      throw Exception('Invoice not found.');
    }
    if (inv.status == 'paid') {
      throw Exception('Paid invoice is locked and cannot be modified.');
    }
    if (!{'draft', 'sent', 'paid', 'overdue'}.contains(status)) {
      throw ArgumentError('Invalid status.');
    }

    final now = DateTime.now().toUtc();
    final updated = await Invoice.db.updateRow(
      session,
      inv.copyWith(
        status: status,
        paidAt: status == 'paid' ? now : inv.paidAt,
        updatedAt: now,
      ),
    );

    if (status == 'sent') {
      await session.serverpod.futureCalls
          .callAtTime(updated.dueAt.isAfter(now) ? updated.dueAt : now)
          .overdueInvoiceCall
          .invoke(updated);
    }
    return updated;
  }

  Future<List<Invoice>> listInvoices(Session session) async {
    final userId = requireAuthUserId(session);
    return Invoice.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<List<InvoiceItem>> listItems(Session session, int invoiceId) async {
    final userId = requireAuthUserId(session);
    final inv = await Invoice.db.findById(session, invoiceId);
    if (inv == null || inv.ownerId != userId) {
      throw Exception('Invoice not found.');
    }
    return InvoiceItem.db.find(
      session,
      where: (t) => t.invoiceId.equals(invoiceId) & t.ownerId.equals(userId),
    );
  }

  /// Builds a valid minimal PDF containing invoice metadata, line items, and totals.
  Future<ByteData> exportPdf(Session session, int invoiceId) async {
    final userId = requireAuthUserId(session);
    final inv = await Invoice.db.findById(session, invoiceId);
    if (inv == null || inv.ownerId != userId) {
      throw Exception('Invoice not found.');
    }
    final items = await listItems(session, invoiceId);

    final lines = <String>[
      'Invoice: ${inv.invoiceNumber} (${inv.status.toUpperCase()})',
      'Client: ${inv.clientName}',
      'Subtotal: ${_fmt(inv.subtotalCents)} | Tax (${inv.taxRatePercent}%): ${_fmt(inv.taxCents)} | Total: ${_fmt(inv.totalCents)}',
      ...items.map(
        (i) =>
            '- ${i.description} x${i.quantity} @ ${_fmt(i.unitPriceCents)} = ${_fmt(i.lineTotalCents)}',
      ),
    ];

    final streamText = StringBuffer('BT /F1 12 Tf 40 760 Td ');
    for (var i = 0; i < lines.length; i++) {
      final safe = lines[i].replaceAll('(', '[').replaceAll(')', ']');
      streamText.write('($safe) Tj 0 -18 Td ');
    }
    streamText.write('ET');

    final pdf =
        '%PDF-1.4\n'
        '1 0 obj<< /Type /Catalog /Pages 2 0 R >>endobj\n'
        '2 0 obj<< /Type /Pages /Kids [3 0 R] /Count 1 >>endobj\n'
        '3 0 obj<< /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Contents 4 0 R >>endobj\n'
        '4 0 obj<< /Length ${streamText.length} >>stream\n$streamText\nendstream\nendobj\n'
        '%%EOF';
    final bytes = Uint8List.fromList(latin1.encode(pdf));
    return ByteData.sublistView(bytes);
  }

  static String _fmt(int cents) {
    final abs = cents.abs();
    return '${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
  }
}
