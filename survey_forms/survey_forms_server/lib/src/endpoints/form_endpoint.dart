import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class FormEndpoint extends Endpoint {
  static String _randomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rng = Random.secure();
    return List.generate(6, (_) => chars[rng.nextInt(chars.length)]).join();
  }

  Future<SurveyForm> createForm(
    Session session, {
    required String title,
    required List<String> prompts,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || prompts.isEmpty) {
      throw ArgumentError('Title and at least one question are required.');
    }

    return session.db.transaction((transaction) async {
      final form = await SurveyForm.db.insertRow(
        session,
        SurveyForm(
          ownerId: userId,
          title: cleanTitle,
          shareCode: _randomCode(),
          isOpen: true,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );
      for (var i = 0; i < prompts.length; i++) {
        await SurveyQuestion.db.insertRow(
          session,
          SurveyQuestion(
            formId: form.id!,
            orderIndex: i,
            prompt: prompts[i].trim(),
            optionsJson: '[]',
          ),
          transaction: transaction,
        );
      }
      return form;
    });
  }

  Future<List<SurveyForm>> listMyForms(Session session) async {
    final userId = requireAuthUserId(session);
    return SurveyForm.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<List<SurveyQuestion>> getQuestionsByCode(
    Session session,
    String shareCode,
  ) async {
    final form = await SurveyForm.db.findFirstRow(
      session,
      where: (t) => t.shareCode.equals(shareCode.trim().toUpperCase()),
    );
    if (form == null) throw Exception('Form not found.');
    return SurveyQuestion.db.find(
      session,
      where: (t) => t.formId.equals(form.id!),
      orderByList: (t) => [t.orderIndex.asc()],
    );
  }

  Future<SurveyResponse> submitResponse(
    Session session, {
    required String shareCode,
    required Map<int, String> answersByQuestionId,
  }) async {
    final form = await SurveyForm.db.findFirstRow(
      session,
      where: (t) => t.shareCode.equals(shareCode.trim().toUpperCase()),
    );
    if (form == null) throw Exception('Form not found.');
    if (!form.isOpen) throw Exception('This form is closed.');

    return session.db.transaction((transaction) async {
      final resp = await SurveyResponse.db.insertRow(
        session,
        SurveyResponse(formId: form.id!, submittedAt: DateTime.now().toUtc()),
        transaction: transaction,
      );
      for (final entry in answersByQuestionId.entries) {
        await SurveyAnswer.db.insertRow(
          session,
          SurveyAnswer(
            responseId: resp.id!,
            questionId: entry.key,
            value: entry.value.trim(),
          ),
          transaction: transaction,
        );
      }
      return resp;
    });
  }

  Future<SurveyForm> closeForm(Session session, int formId) async {
    final userId = requireAuthUserId(session);
    final form = await SurveyForm.db.findById(session, formId);
    if (form == null || form.ownerId != userId) {
      throw Exception('Form not found.');
    }
    return SurveyForm.db.updateRow(session, form.copyWith(isOpen: false));
  }

  Future<List<QuestionSummary>> resultsSummary(
    Session session,
    int formId,
  ) async {
    final userId = requireAuthUserId(session);
    final form = await SurveyForm.db.findById(session, formId);
    if (form == null || form.ownerId != userId) {
      throw Exception('Form not found.');
    }
    final questions = await SurveyQuestion.db.find(
      session,
      where: (t) => t.formId.equals(formId),
      orderByList: (t) => [t.orderIndex.asc()],
    );
    final summaries = <QuestionSummary>[];
    for (final q in questions) {
      final answers = await SurveyAnswer.db.find(
        session,
        where: (t) => t.questionId.equals(q.id!),
      );
      final counts = <String, int>{};
      for (final a in answers) {
        counts[a.value] = (counts[a.value] ?? 0) + 1;
      }
      summaries.add(
        QuestionSummary(
          questionId: q.id!,
          prompt: q.prompt,
          countsJson: jsonEncode(counts),
        ),
      );
    }
    return summaries;
  }

  Future<String> exportCsv(Session session, int formId) async {
    final userId = requireAuthUserId(session);
    final form = await SurveyForm.db.findById(session, formId);
    if (form == null || form.ownerId != userId) {
      throw Exception('Form not found.');
    }
    final responses = await SurveyResponse.db.find(
      session,
      where: (t) => t.formId.equals(formId),
    );
    final buf = StringBuffer('responseId,questionId,value\n');
    for (final r in responses) {
      final answers = await SurveyAnswer.db.find(
        session,
        where: (t) => t.responseId.equals(r.id!),
      );
      for (final a in answers) {
        final safe = a.value.replaceAll('"', '""');
        buf.writeln('${r.id},${a.questionId},"$safe"');
      }
    }
    return buf.toString();
  }
}
