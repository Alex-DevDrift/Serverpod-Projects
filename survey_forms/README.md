# survey_forms

A survey and form builder with share codes, response collection, aggregated counts summary, form closing, and CSV export built with Flutter and Serverpod (free, local-only setup).

## Idea
Create forms with questions, share a 6-character code to collect responses, summarize answer counts, export CSV, and close forms to stop accepting new submissions.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Creator-only form management, results summary, and CSV export
- Share-code response submission
- Form closing that rejects subsequent submissions
- Aggregated response count summaries (`QuestionSummary`)

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Forms Home (`FormsHomeScreen`)**: Create survey card and list of forms with share code and Close action.

## Models
- `SurveyForm` (`ownerId`, `title`, `shareCode`, `isOpen`, `createdAt`)
- `SurveyQuestion` (`formId`, `orderIndex`, `prompt`, `optionsJson`)
- `SurveyResponse` (`formId`, `submittedAt`)
- `SurveyAnswer` (`responseId`, `questionId`, `value`)
- `QuestionSummary` (DTO)

## Endpoints
- `FormEndpoint`: `createForm`, `listMyForms`, `getQuestionsByCode`, `submitResponse`, `closeForm`, `resultsSummary`, `exportCsv`

## How to Run
```powershell
cd survey_forms
dart pub get
cd survey_forms_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `survey_forms_server`, `flutter test` in `survey_forms_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: conditional branching logic and file upload fields.
