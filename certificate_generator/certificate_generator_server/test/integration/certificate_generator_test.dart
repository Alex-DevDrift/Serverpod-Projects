import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given CertificateEndpoint', (sessionBuilder, endpoints) {
    final hostId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final hostSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        hostId.toString(),
        <Scope>{},
      ),
    );

    test('unique verifiable codes, bulk count matches, wrong code fails', () async {
      final tmpl = await endpoints.certificate.createTemplate(
        hostSession,
        eventName: 'Dart Hackathon',
        issuerName: 'Campus Tech Club',
        bodyText: 'Awarded for completing the build challenge.',
      );

      final issued = await endpoints.certificate.issueBulk(
        hostSession,
        templateId: tmpl.id!,
        recipientNames: ['Member 101', 'Member 102', 'Member 103'],
      );
      expect(issued.length, 3);
      final codes = issued.map((c) => c.verificationCode).toSet();
      expect(codes.length, 3);

      final verified = await endpoints.certificate.verifyByCode(
        sessionBuilder,
        issued.first.verificationCode,
      );
      expect(verified?.recipientName, 'Member 101');

      final missing = await endpoints.certificate.verifyByCode(
        sessionBuilder,
        'CERT-INVALID',
      );
      expect(missing, isNull);

      final pdf = await endpoints.certificate.exportPdf(
        hostSession,
        issued.first.id!,
      );
      final pdfText = latin1.decode(
        pdf.buffer.asUint8List(pdf.offsetInBytes, pdf.lengthInBytes),
      );
      expect(pdfText, contains(issued.first.verificationCode));
    });
  });
}
