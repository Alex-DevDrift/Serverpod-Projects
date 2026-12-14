# secure_file_vault

Personal file vault with SHA-256 hashed expiring share links, revocation, and download audit logging built with Flutter and Serverpod.

## Idea
Upload files with type/size limits, generate random share links that expire (1h / 1d / 7d) or can be revoked anytime, and inspect every download in an access audit log.

## Features
- Email/password login (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- File upload, list, and delete with MIME type & 5 MB size validation
- Cryptographically random 32-byte share tokens; server stores only SHA-256 `tokenHash`
- Expiry (1 hour / 1 day / 7 days) + immediate revocation + `VaultCleanupCall` (`FutureCall`)
- Web download route (`/share/**`) and access audit log (`AccessLog`)

## Security Note
This app does **not** claim client-side or end-to-end encryption; it provides authenticated ownership checks, hashed bearer share tokens, expiry/revocation enforcement, and download audit logging.

## Screens
Login, My Files (+ Upload), Share Settings & Audit Log.

## Models
`UserProfile`, `VaultFile`, `ShareLink`, `AccessLog`, `CreatedShareLink`, `VaultCleanupPayload`.

## Endpoints
`ProfileEndpoint`, `FileEndpoint`, `ShareEndpoint` + `VaultDownloadRoute` (`/share/**`).

## How to Run
```powershell
cd "D:\My Projects\ServerPod\secure_file_vault"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `secure_file_vault_server` integration tests (`dart test`): **2/2 passed** (greeting, hashed token + invalid token rejection + audit log + revoke + expiry + owner isolation).
  - `secure_file_vault_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (create share link flow).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: end-to-end encryption, virus scanning, and public file hosting.
