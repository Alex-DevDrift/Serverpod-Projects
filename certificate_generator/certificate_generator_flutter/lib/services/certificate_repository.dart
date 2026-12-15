import 'package:certificate_generator_client/certificate_generator_client.dart';

abstract class CertificateRepository {
  Future<CertificateTemplate> createTemplate({
    required String eventName,
    required String issuerName,
    required String bodyText,
  });
  Future<List<Certificate>> issueBulk({
    required int templateId,
    required List<String> recipientNames,
  });
  Future<List<Certificate>> listCertificates({int? templateId});
  Future<Certificate?> verifyByCode(String code);
}

class ServerpodCertificateRepository implements CertificateRepository {
  ServerpodCertificateRepository(this.client);

  final Client client;

  @override
  Future<CertificateTemplate> createTemplate({
    required String eventName,
    required String issuerName,
    required String bodyText,
  }) =>
      client.certificate.createTemplate(
        eventName: eventName,
        issuerName: issuerName,
        bodyText: bodyText,
      );

  @override
  Future<List<Certificate>> issueBulk({
    required int templateId,
    required List<String> recipientNames,
  }) =>
      client.certificate.issueBulk(
        templateId: templateId,
        recipientNames: recipientNames,
      );

  @override
  Future<List<Certificate>> listCertificates({int? templateId}) =>
      client.certificate.listCertificates(templateId: templateId);

  @override
  Future<Certificate?> verifyByCode(String code) =>
      client.certificate.verifyByCode(code);
}
