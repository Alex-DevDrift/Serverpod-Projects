# attendance_checkin

Session-based attendance check-in with live present lists and CSV export built with Flutter and Serverpod.

## Idea
An organiser starts a session with a 6-character code, participants check in without GPS or biometrics, the present list updates live, and attendance can be exported as CSV.

## Features
- Organiser login & session creation/closing with short code & expiry
- Unauthenticated participant check-in by code + ID + name
- Duplicate check-in and closed/expired session rejection
- Real-time `presentList` WebSocket stream
- CSV export via `SessionEndpoint.exportCsv` and `/export/csv` web route

## Screens
Participant Check-In, Login (Organiser), Sessions, Live Session + Export.

## Models
`UserProfile`, `AttendanceSession`, `CheckIn`, `PresentListUpdate`.

## Endpoints
`ProfileEndpoint`, `SessionEndpoint` (`create`, `close`, `mySessions`, `checkIn`, `presentList`, `exportCsv`) + `CsvExportRoute` (`/export/csv`).

## How to Run
```powershell
cd "D:\My Projects\ServerPod\attendance_checkin"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `attendance_checkin_server` integration tests (`dart test`): **2/2 passed** (greeting, check-in + live stream + duplicate rejection + CSV export + closed session rejection).
  - `attendance_checkin_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (participant check-in form).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: face recognition, GPS, and biometrics.
