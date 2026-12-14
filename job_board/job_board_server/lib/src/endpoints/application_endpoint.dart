import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class ApplicationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _maxPdfBytes = 5 * 1024 * 1024;

  bool _isPdfBytes(ByteData data) {
    if (data.lengthInBytes < 5) return false;
    // "%PDF-"
    return data.getUint8(0) == 0x25 &&
        data.getUint8(1) == 0x50 &&
        data.getUint8(2) == 0x44 &&
        data.getUint8(3) == 0x46 &&
        data.getUint8(4) == 0x2D;
  }

  Future<Application> apply(
    Session session,
    int jobPostId,
    String coverNote,
    String fileName,
    String mimeType,
    ByteData pdfBytes,
  ) async {
    final candidateId = ProfileEndpoint.requireUserId(session);
    final post = await JobPost.db.findById(session, jobPostId);
    if (post == null || post.status != 'approved') {
      throw Exception('Job post is not open for applications.');
    }
    if (!post.deadline.isAfter(DateTime.now().toUtc())) {
      throw Exception('Job post deadline has passed.');
    }
    if (mimeType != 'application/pdf' || !_isPdfBytes(pdfBytes)) {
      throw Exception('Resume must be a valid PDF file.');
    }
    if (pdfBytes.lengthInBytes > _maxPdfBytes) {
      throw Exception('Resume PDF must be 5 MB or smaller.');
    }

    final existing = await Application.db.findFirstRow(
      session,
      where: (t) =>
          t.jobPostId.equals(jobPostId) & t.candidateId.equals(candidateId),
    );
    if (existing != null) {
      throw Exception('You have already applied to this opening.');
    }

    return session.db.transaction((transaction) async {
      final now = DateTime.now().toUtc();
      final app = await Application.db.insertRow(
        session,
        Application(
          jobPostId: jobPostId,
          candidateId: candidateId,
          coverNote: coverNote.trim(),
          status: 'applied',
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      await ResumeFile.db.insertRow(
        session,
        ResumeFile(
          applicationId: app.id!,
          candidateId: candidateId,
          employerId: post.employerId,
          fileName: fileName.trim().isEmpty ? 'resume.pdf' : fileName.trim(),
          mimeType: 'application/pdf',
          sizeBytes: pdfBytes.lengthInBytes,
          bytes: pdfBytes,
          createdAt: now,
        ),
        transaction: transaction,
      );
      return app;
    });
  }

  Future<List<Application>> myApplications(Session session) async {
    final candidateId = ProfileEndpoint.requireUserId(session);
    return Application.db.find(
      session,
      where: (t) => t.candidateId.equals(candidateId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<List<Application>> applicantsForPost(
    Session session,
    int jobPostId,
  ) async {
    final employerId = ProfileEndpoint.requireUserId(session);
    final post = await JobPost.db.findById(session, jobPostId);
    if (post == null || post.employerId != employerId) {
      throw Exception('Access denied.');
    }
    return Application.db.find(
      session,
      where: (t) => t.jobPostId.equals(jobPostId),
      orderBy: (t) => t.createdAt,
    );
  }

  Future<Application> updateApplicationStatus(
    Session session,
    int applicationId,
    String status,
  ) async {
    final employerId = ProfileEndpoint.requireUserId(session);
    if (status != 'shortlisted' && status != 'rejected') {
      throw Exception('Status must be shortlisted or rejected.');
    }
    final app = await Application.db.findById(session, applicationId);
    if (app == null) throw Exception('Application not found.');
    final post = await JobPost.db.findById(session, app.jobPostId);
    if (post == null || post.employerId != employerId) {
      throw Exception('Access denied.');
    }
    app.status = status;
    app.updatedAt = DateTime.now().toUtc();
    return Application.db.updateRow(session, app);
  }

  Future<ResumeFile> downloadResume(
    Session session,
    int applicationId,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final resume = await ResumeFile.db.findFirstRow(
      session,
      where: (t) => t.applicationId.equals(applicationId),
    );
    if (resume == null) {
      throw Exception('Resume not found.');
    }
    if (resume.candidateId != userId && resume.employerId != userId) {
      throw Exception('Access denied.');
    }
    return resume;
  }
}
