import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given FormEndpoint', (sessionBuilder, endpoints) {
    final creatorId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final otherId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final creatorSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        creatorId.toString(),
        <Scope>{},
      ),
    );
    final otherSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        otherId.toString(),
        <Scope>{},
      ),
    );

    test('closed form rejects responses, counts match, creator-only access', () async {
      final form = await endpoints.form.createForm(
        creatorSession,
        title: 'Workshop Feedback',
        prompts: ['Rate the session (1-5)'],
      );
      final qs = await endpoints.form.getQuestionsByCode(
        otherSession,
        form.shareCode,
      );

      await endpoints.form.submitResponse(
        otherSession,
        shareCode: form.shareCode,
        answersByQuestionId: {qs.first.id!: '5'},
      );
      await endpoints.form.submitResponse(
        otherSession,
        shareCode: form.shareCode,
        answersByQuestionId: {qs.first.id!: '5'},
      );

      final summary = await endpoints.form.resultsSummary(
        creatorSession,
        form.id!,
      );
      final counts = jsonDecode(summary.first.countsJson) as Map<String, dynamic>;
      expect(counts['5'], 2);

      // Non-creator cannot view results or close form.
      await expectLater(
        endpoints.form.resultsSummary(otherSession, form.id!),
        throwsException,
      );
      await expectLater(
        endpoints.form.closeForm(otherSession, form.id!),
        throwsException,
      );

      await endpoints.form.closeForm(creatorSession, form.id!);
      await expectLater(
        endpoints.form.submitResponse(
          otherSession,
          shareCode: form.shareCode,
          answersByQuestionId: {qs.first.id!: '4'},
        ),
        throwsException,
      );
    });
  });
}
