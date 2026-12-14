import 'dart:typed_data';

import 'package:job_board_server/src/future_calls/expire_job_call.dart';
import 'package:job_board_server/src/generated/protocol.dart';
import 'package:serverpod_test/serverpod_test.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Job, Moderation, and Application endpoints', (sessionBuilder, endpoints) {
    final employer1 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('emp-101', {}),
    );
    final employer2 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('emp-102', {}),
    );
    final mod = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('mod-201', {}),
    );
    final cand1 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('cand-301', {}),
    );
    final cand2 = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('cand-302', {}),
    );

    final validPdf = ByteData.sublistView(
      Uint8List.fromList([0x25, 0x50, 0x44, 0x46, 0x2D, 0x31, 0x2E, 0x34]),
    );
    final fakePng = ByteData.sublistView(
      Uint8List.fromList([0x89, 0x50, 0x4E, 0x47]),
    );

    test('moderation, PDF-only resume privacy, employer shortlist, and deadline expiry', () async {
      await endpoints.profile.updateProfile(employer1, 'Employer 101', role: 'employer');
      await endpoints.profile.updateProfile(employer2, 'Employer 102', role: 'employer');
      await endpoints.profile.updateProfile(mod, 'Moderator 201', role: 'moderator');
      await endpoints.profile.getProfile(cand1);
      await endpoints.profile.getProfile(cand2);

      final post = await endpoints.job.create(
        employer1,
        'Flutter Intern',
        'Tech Lab',
        'internship',
        'Remote',
        'Build Dart & Serverpod features',
        DateTime.now().toUtc().add(const Duration(days: 7)),
      );
      expect(post.status, 'pending');

      // Pending post is not in browse until moderator approves.
      expect(await endpoints.job.browse(cand1), isEmpty);
      await endpoints.moderation.approvePost(mod, post.id!);
      expect((await endpoints.job.browse(cand1)).length, 1);

      // Non-PDF resume is rejected.
      await expectLater(
        endpoints.application.apply(
          cand1,
          post.id!,
          'Cover note',
          'resume.png',
          'image/png',
          fakePng,
        ),
        throwsException,
      );

      // Valid PDF accepted.
      final app = await endpoints.application.apply(
        cand1,
        post.id!,
        'Excited to apply',
        'cv.pdf',
        'application/pdf',
        validPdf,
      );

      // Candidate sees only own applications.
      expect((await endpoints.application.myApplications(cand1)).length, 1);
      expect(await endpoints.application.myApplications(cand2), isEmpty);

      // Employer 2 cannot view applicants or resume for Employer 1's post.
      await expectLater(
        endpoints.application.applicantsForPost(employer2, post.id!),
        throwsException,
      );
      await expectLater(
        endpoints.application.downloadResume(cand2, app.id!),
        throwsException,
      );

      // Employer 1 can view applicants, download resume, and shortlist.
      final applicants = await endpoints.application.applicantsForPost(employer1, post.id!);
      expect(applicants.length, 1);
      final resume = await endpoints.application.downloadResume(employer1, app.id!);
      expect(resume.fileName, 'cv.pdf');
      final shortlisted = await endpoints.application.updateApplicationStatus(
        employer1,
        app.id!,
        'shortlisted',
      );
      expect(shortlisted.status, 'shortlisted');

      // Expired post accepts no applications.
      final session = employer1.build();
      try {
        post.status = 'approved';
        post.deadline = DateTime.now().toUtc().subtract(const Duration(minutes: 5));
        await JobPost.db.updateRow(session, post);
        await ExpireJobCall().invoke(session, ExpireJobPayload(jobPostId: post.id!));
      } finally {
        await session.close();
      }
      await expectLater(
        endpoints.application.apply(
          cand2,
          post.id!,
          'Late apply',
          'cv2.pdf',
          'application/pdf',
          validPdf,
        ),
        throwsException,
      );
    });
  });
}
