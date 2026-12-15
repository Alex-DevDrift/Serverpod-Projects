# clinic_token_queue

A clinic token queue and live waiting board app for issuing tokens, calling the next visitor, skipping/marking done, and estimating wait times built with Flutter and Serverpod (free, local-only setup).

## Idea
A clinic counter issues sequential queue tokens, broadcasts live waiting board updates via Serverpod streams, calculates estimated wait times, and enforces doctor-only token progression so no token is called twice.

## Features
- Counter creation with doctor secret `doctorToken`
- Sequential transactional token issuing (`issueToken`)
- Doctor-only `callNext`, `markDone`, and `skipToken`
- Live waiting board stream (`watchBoard`)
- Estimated wait calculation (`waitingCount * avgConsultMinutes`) and daily completed count

## Screens
- **Queue Home (`QueueHomeScreen`)**: Open counter card, Now Serving status banner with Call Next button, Take Token form, and live waiting list.

## Models
- `Counter` (`name`, `code`, `doctorToken`, `currentTokenNumber`, `avgConsultMinutes`, `isOpen`, `createdAt`)
- `Token` (`counterId`, `tokenNumber`, `patientLabel`, `status`, `issuedAt`, `calledAt`, `completedAt`)
- `CounterCreateResult`, `QueueBoardState` (DTOs)

## Endpoints
- `QueueEndpoint`: `createCounter`, `issueToken`, `callNext`, `markDone`, `skipToken`, `getBoard`, `watchBoard` (stream)

## How to Run
```powershell
cd clinic_token_queue
dart pub get
cd clinic_token_queue_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `clinic_token_queue_server`, `flutter test` in `clinic_token_queue_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: SMS alerts and multi-counter routing transfers.
