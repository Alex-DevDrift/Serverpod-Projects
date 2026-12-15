import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../../lib/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given InvoiceEndpoint', (sessionBuilder, endpoints) {
    final userAId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final userBId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final sessionA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userAId.toString(),
        <Scope>{},
      ),
    );
    final sessionB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userBId.toString(),
        <Scope>{},
      ),
    );

    test('exact integer totals, paid invoice locked, PDF matches screen', () async {
      final clientRec = await endpoints.invoice.createClient(
        sessionA,
        name: 'Acme Studio',
        email: 'billing@acme.example',
        address: '100 Market St',
      );

      final inv = await endpoints.invoice.createInvoice(
        sessionA,
        clientId: clientRec.id!,
        invoiceNumber: 'INV-1001',
        taxRatePercent: 18,
        items: [
          InvoiceItem(
            invoiceId: 0,
            ownerId: userAId,
            description: 'UI Design',
            quantity: 2,
            unitPriceCents: 5000,
            lineTotalCents: 0,
          ),
        ],
      );
      expect(inv.subtotalCents, 10000);
      expect(inv.taxCents, 1800);
      expect(inv.totalCents, 11800);

      final pdfBytes = await endpoints.invoice.exportPdf(sessionA, inv.id!);
      final pdfText = latin1.decode(
        pdfBytes.buffer.asUint8List(
          pdfBytes.offsetInBytes,
          pdfBytes.lengthInBytes,
        ),
      );
      expect(pdfText, startsWith('%PDF-1.4'));
      expect(pdfText, contains('INV-1001'));
      expect(pdfText, contains('118.00'));

      final paid = await endpoints.invoice.updateStatus(
        sessionA,
        invoiceId: inv.id!,
        status: 'paid',
      );
      expect(paid.status, 'paid');

      // Paid invoice is locked.
      await expectLater(
        endpoints.invoice.updateStatus(
          sessionA,
          invoiceId: inv.id!,
          status: 'draft',
        ),
        throwsException,
      );

      // User B cannot access User A's invoices.
      await expectLater(
        endpoints.invoice.exportPdf(sessionB, inv.id!),
        throwsException,
      );
    });
  });
}
