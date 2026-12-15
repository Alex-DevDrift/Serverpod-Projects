import 'package:certificate_generator/screens/certificate_home_screen.dart';
import 'package:certificate_generator/services/certificate_repository.dart';
import 'package:certificate_generator/theme/app_theme.dart';
import 'package:certificate_generator_client/certificate_generator_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeCertificateRepository implements CertificateRepository {
  final List<Certificate> _certs = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<CertificateTemplate> createTemplate({
    required String eventName,
    required String issuerName,
    required String bodyText,
  }) async =>
      CertificateTemplate(
        id: 1,
        ownerId: _userId,
        eventName: eventName,
        issuerName: issuerName,
        bodyText: bodyText,
        createdAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<List<Certificate>> issueBulk({
    required int templateId,
    required List<String> recipientNames,
  }) async {
    for (final name in recipientNames) {
      _certs.add(
        Certificate(
          id: _certs.length + 1,
          templateId: templateId,
          ownerId: _userId,
          recipientName: name,
          eventName: 'Annual Tech Summit',
          verificationCode: 'CERT-100${_certs.length + 1}',
          issuedAt: DateTime.utc(2026, 1, 1),
        ),
      );
    }
    return List.of(_certs);
  }

  @override
  Future<List<Certificate>> listCertificates({int? templateId}) async =>
      List.of(_certs);

  @override
  Future<Certificate?> verifyByCode(String code) async =>
      _certs.where((c) => c.verificationCode == code).firstOrNull;
}

void main() {
  testWidgets('Bulk generate certificates and verify code', (tester) async {
    final repo = _FakeCertificateRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: CertificateHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Recipient names (one per line)'),
      'Member 101\nMember 102',
    );
    await tester.tap(find.text('Generate Certificates'));
    await tester.pumpAndSettle();

    expect(find.text('Member 101'), findsOneWidget);
    expect(find.text('Member 102'), findsOneWidget);
  });
}
