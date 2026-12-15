import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class CertificateEndpoint extends Endpoint {
  static String _randomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rng = Random.secure();
    return 'CERT-${List.generate(8, (_) => chars[rng.nextInt(chars.length)]).join()}';
  }

  Future<CertificateTemplate> createTemplate(
    Session session, {
    required String eventName,
    required String issuerName,
    required String bodyText,
  }) async {
    final userId = requireAuthUserId(session);
    if (eventName.trim().isEmpty || issuerName.trim().isEmpty) {
      throw ArgumentError('Event name and issuer name are required.');
    }
    return CertificateTemplate.db.insertRow(
      session,
      CertificateTemplate(
        ownerId: userId,
        eventName: eventName.trim(),
        issuerName: issuerName.trim(),
        bodyText: bodyText.trim().isEmpty
            ? 'For active participation and completion.'
            : bodyText.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Certificate>> issueBulk(
    Session session, {
    required int templateId,
    required List<String> recipientNames,
  }) async {
    final userId = requireAuthUserId(session);
    final tmpl = await CertificateTemplate.db.findById(session, templateId);
    if (tmpl == null || tmpl.ownerId != userId) {
      throw Exception('Template not found.');
    }
    final cleanNames = recipientNames
        .map((n) => n.trim())
        .where((n) => n.isNotEmpty)
        .toList();
    if (cleanNames.isEmpty) {
      throw ArgumentError('Provide at least one recipient name.');
    }

    final now = DateTime.now().toUtc();
    final rows = cleanNames
        .map(
          (name) => Certificate(
            templateId: templateId,
            ownerId: userId,
            recipientName: name,
            eventName: tmpl.eventName,
            verificationCode: _randomCode(),
            issuedAt: now,
          ),
        )
        .toList();
    return Certificate.db.insert(session, rows);
  }

  Future<List<Certificate>> listCertificates(
    Session session, {
    int? templateId,
  }) async {
    final userId = requireAuthUserId(session);
    return Certificate.db.find(
      session,
      where: (t) => templateId == null
          ? t.ownerId.equals(userId)
          : t.ownerId.equals(userId) & t.templateId.equals(templateId),
      orderByList: (t) => [t.issuedAt.desc()],
    );
  }

  Future<Certificate?> verifyByCode(Session session, String code) async {
    final clean = code.trim().toUpperCase();
    if (clean.isEmpty) return null;
    return Certificate.db.findFirstRow(
      session,
      where: (t) => t.verificationCode.equals(clean),
    );
  }

  Future<ByteData> exportPdf(Session session, int certificateId) async {
    final userId = requireAuthUserId(session);
    final cert = await Certificate.db.findById(session, certificateId);
    if (cert == null || cert.ownerId != userId) {
      throw Exception('Certificate not found.');
    }
    final text =
        'BT /F1 14 Tf 50 720 Td '
        '(Certificate of Participation) Tj 0 -24 Td '
        '(Recipient: ${cert.recipientName}) Tj 0 -20 Td '
        '(Event: ${cert.eventName}) Tj 0 -20 Td '
        '(Code: ${cert.verificationCode}) Tj ET';
    final pdf =
        '%PDF-1.4\n'
        '1 0 obj<< /Type /Catalog /Pages 2 0 R >>endobj\n'
        '2 0 obj<< /Type /Pages /Kids [3 0 R] /Count 1 >>endobj\n'
        '3 0 obj<< /Type /Page /Parent 2 0 R /MediaBox [0 0 792 612] /Contents 4 0 R >>endobj\n'
        '4 0 obj<< /Length ${text.length} >>stream\n$text\nendstream\nendobj\n'
        '%%EOF';
    return ByteData.sublistView(Uint8List.fromList(latin1.encode(pdf)));
  }
}
