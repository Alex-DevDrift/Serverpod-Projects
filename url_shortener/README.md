# url_shortener

A privacy-light URL shortener with safety validation, caching, and daily click analytics built with Flutter and Serverpod.

## Idea
Create short links with optional custom slugs, redirect via `/r/<slug>`, and view clicks per day.

## Features
- Email/password login (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Create short links with optional custom slug + per-user rate limit (10/min)
- Strict URL safety validation (http/https only; rejects `javascript:`, `data:`, localhost, and private IPs)
- Cached redirect route (`/r/**`) recording 1 click per visit
- Privacy-light daily click counts chart & link disable

## Screens
Login, My Short Links (+ Create Link), Link Stats.

## Models
`UserProfile`, `ShortLink`, `Click`, `DailyClickCount`, `LinkStats`.

## Endpoints
`ProfileEndpoint`, `LinkEndpoint` (`create`, `list`, `stats`, `disable`, `openLink`) + `RedirectRoute` (`/r/**`).

## How to Run
```powershell
cd "D:\My Projects\ServerPod\url_shortener"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `url_shortener_server` integration tests (`dart test`): **4/4 passed** (greeting, unsafe URL rejection, click counting + owner isolation + disable stopping redirect, and rate limit).
  - `url_shortener_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (create short link and view daily click stats).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: paid plans, QR codes, and geo/device tracking.
