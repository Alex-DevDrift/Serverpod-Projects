import 'dart:typed_data';

import 'package:invoice_maker_client/invoice_maker_client.dart';

abstract class InvoiceRepository {
  Future<List<ClientRecord>> listClients();
  Future<ClientRecord> createClient({
    required String name,
    required String email,
    required String address,
  });
  Future<List<Invoice>> listInvoices();
  Future<Invoice> createInvoice({
    required int clientId,
    required String invoiceNumber,
    required int taxRatePercent,
    required List<InvoiceItem> items,
  });
  Future<Invoice> updateStatus({
    required int invoiceId,
    required String status,
  });
  Future<ByteData> exportPdf(int invoiceId);
}

class ServerpodInvoiceRepository implements InvoiceRepository {
  ServerpodInvoiceRepository(this.client);

  final Client client;

  @override
  Future<List<ClientRecord>> listClients() => client.invoice.listClients();

  @override
  Future<ClientRecord> createClient({
    required String name,
    required String email,
    required String address,
  }) =>
      client.invoice.createClient(name: name, email: email, address: address);

  @override
  Future<List<Invoice>> listInvoices() => client.invoice.listInvoices();

  @override
  Future<Invoice> createInvoice({
    required int clientId,
    required String invoiceNumber,
    required int taxRatePercent,
    required List<InvoiceItem> items,
  }) =>
      client.invoice.createInvoice(
        clientId: clientId,
        invoiceNumber: invoiceNumber,
        taxRatePercent: taxRatePercent,
        items: items,
      );

  @override
  Future<Invoice> updateStatus({
    required int invoiceId,
    required String status,
  }) =>
      client.invoice.updateStatus(invoiceId: invoiceId, status: status);

  @override
  Future<ByteData> exportPdf(int invoiceId) =>
      client.invoice.exportPdf(invoiceId);
}
