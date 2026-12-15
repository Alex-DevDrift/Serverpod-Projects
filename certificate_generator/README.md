# certificate_generator

A bulk certificate generator with event templates, unique verification codes, PDF export, and public code verification built with Flutter and Serverpod (free, local-only setup).

## Idea
Create an event certificate template, issue bulk certificates from a participant list with unique verification codes, export `%PDF-1.4` documents, and verify certificates by ID.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Certificate template creation (`CertificateTemplate`)
- Bulk certificate issuance with unique `CERT-...` verification codes
- Public verification endpoint (`verifyByCode`)
- Server-generated `%PDF-1.4` export (`exportPdf`)

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Certificates (`CertificateHomeScreen`)**: Bulk generation card, verification lookup card, and issued certificates list.

## Models
- `CertificateTemplate` (`ownerId`, `eventName`, `issuerName`, `bodyText`, `createdAt`)
- `Certificate` (`templateId`, `ownerId`, `recipientName`, `eventName`, `verificationCode`, `issuedAt`)

## Endpoints
- `CertificateEndpoint`: `createTemplate`, `issueBulk`, `listCertificates`, `verifyByCode`, `exportPdf`

## How to Run
```powershell
cd certificate_generator
dart pub get
cd certificate_generator_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `certificate_generator_server`, `flutter test` in `certificate_generator_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: custom font embedding and ZIP archive bundling.
