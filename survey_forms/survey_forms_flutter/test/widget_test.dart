import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:survey_forms/screens/forms_home_screen.dart';
import 'package:survey_forms/services/form_repository.dart';
import 'package:survey_forms/theme/app_theme.dart';
import 'package:survey_forms_client/survey_forms_client.dart';

class _FakeFormRepository implements FormRepository {
  final List<SurveyForm> _forms = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<SurveyForm> createForm({
    required String title,
    required List<String> prompts,
  }) async {
    final f = SurveyForm(
      id: _forms.length + 1,
      ownerId: _userId,
      title: title,
      shareCode: 'FORM99',
      isOpen: true,
      createdAt: DateTime.utc(2026, 1, 1),
    );
    _forms.add(f);
    return f;
  }

  @override
  Future<List<SurveyForm>> listMyForms() async => List.of(_forms);

  @override
  Future<SurveyForm> closeForm(int formId) async {
    final idx = _forms.indexWhere((f) => f.id == formId);
    _forms[idx] = _forms[idx].copyWith(isOpen: false);
    return _forms[idx];
  }

  @override
  Future<List<QuestionSummary>> resultsSummary(int formId) async => const [];
}

void main() {
  testWidgets('Publish survey form and close it', (tester) async {
    final repo = _FakeFormRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: FormsHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Form title'),
      'Feedback',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'First question'),
      'How was it?',
    );
    await tester.tap(find.text('Publish Form'));
    await tester.pumpAndSettle();

    expect(find.text('Feedback'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.textContaining('CLOSED'), findsOneWidget);
  });
}
