import 'package:survey_forms_client/survey_forms_client.dart';

abstract class FormRepository {
  Future<List<SurveyForm>> listMyForms();
  Future<SurveyForm> createForm({
    required String title,
    required List<String> prompts,
  });
  Future<SurveyForm> closeForm(int formId);
  Future<List<QuestionSummary>> resultsSummary(int formId);
}

class ServerpodFormRepository implements FormRepository {
  ServerpodFormRepository(this.client);

  final Client client;

  @override
  Future<List<SurveyForm>> listMyForms() => client.form.listMyForms();

  @override
  Future<SurveyForm> createForm({
    required String title,
    required List<String> prompts,
  }) =>
      client.form.createForm(title: title, prompts: prompts);

  @override
  Future<SurveyForm> closeForm(int formId) => client.form.closeForm(formId);

  @override
  Future<List<QuestionSummary>> resultsSummary(int formId) =>
      client.form.resultsSummary(formId);
}
