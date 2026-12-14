# job_board

An internships & jobs board with moderated postings, PDF-only resume privacy, employer shortlisting, and deadline expiry built with Flutter and Serverpod.

## Idea
Employers post openings (moderated before going live), candidates apply with a PDF resume visible only to the candidate and receiving employer, and posts expire at their deadline.

## Features
- Email/password login + candidate/employer/moderator roles
- Moderator approval queue for new job posts
- Searchable openings excluding pending/rejected/expired posts
- PDF-only resume upload (magic bytes `%PDF-` + MIME + 5 MB limit)
- Strict resume privacy (only candidate and receiving employer can download)
- Employer shortlisting/rejection & `ExpireJobCall` (`FutureCall`) at deadline

## Screens
Login, Openings, My Applications, Moderation.

## Models
`UserProfile`, `JobPost`, `Application`, `ResumeFile`, `ExpireJobPayload`.

## Endpoints
`ProfileEndpoint`, `JobEndpoint`, `ModerationEndpoint`, `ApplicationEndpoint`.

## How to Run
```powershell
cd "D:\My Projects\ServerPod\job_board"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `job_board_server` integration tests (`dart test`): **2/2 passed** (greeting, moderation + PDF-only validation + resume privacy + employer shortlist + deadline expiry).
  - `job_board_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (browse approved openings).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: payments, messaging, AI screening, and external job feeds.
