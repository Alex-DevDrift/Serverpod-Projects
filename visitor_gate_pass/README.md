# visitor_gate_pass

A visitor gate pass app where hosts issue expiring pass codes and gate staff verify check-in/check-out with a live inside-now board built with Flutter and Serverpod (free, local-only setup).

## Idea
Hosts create time-limited visitor passes, gate staff check visitors in and out while rejecting expired or already-used passes, and a real-time stream updates the live inside-now board.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Role-based access (`host`, `gate`, `admin` via `GateRole`)
- Single-use pass codes with expiry (`PassExpiryCall` future call)
- Host/admin-only pass cancellation
- Live inside-now stream (`watchInside`)

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Gate Pass (`GatePassHomeScreen`)**: Issue Pass form, Gate Check-In input, Inside Now list with Check Out button, and Issued Passes list.

## Models
- `VisitorPass` (`hostId`, `visitorLabel`, `purpose`, `passCode`, `status`, `expiresAt`, `createdAt`)
- `VisitLog` (`passId`, `visitorLabel`, `passCode`, `checkedInById`, `checkedInAt`, `checkedOutAt`)
- `GateRole` (`authUserId`, `role`, `createdAt`)

## Endpoints
- `PassEndpoint`: `ensureRole`, `createPass`, `cancelPass`, `checkIn`, `checkOut`, `insideNow`, `listMyPasses`, `watchInside` (stream)

## How to Run
```powershell
cd visitor_gate_pass
dart pub get
cd visitor_gate_pass_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `visitor_gate_pass_server`, `flutter test` in `visitor_gate_pass_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: QR camera scanning and badge printing.
