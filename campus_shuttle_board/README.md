# campus_shuttle_board

A campus shuttle schedule and live status board with routes, stops, departure timings, operator-only delay/cancel updates, and expiring status notices built with Flutter and Serverpod (free, local-only setup).

## Idea
Publish campus shuttle routes, stops, and timetables on a Serverpod server, stream live delay/cancellation notices to riders, enforce operator-only updates, and automatically expire stale status notices.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Operator vs rider roles (`ShuttleOperator`)
- Routes, ordered stops, and scheduled trips
- Live status updates (`on_time`, `delayed`, `cancelled`) via `watchBoard` stream
- Automatic expiry of stale `TripStatus` notices after `expiresAt`

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Shuttle Board (`ShuttleHomeScreen`)**: Live departures list with status labels and operator delay control.

## Models
- `ShuttleRoute` (`code`, `name`, `isFavourite`, `createdAt`)
- `ShuttleStop` (`routeId`, `name`, `stopOrder`)
- `Trip` (`routeId`, `routeName`, `departureTime`, `destinationStop`, `createdAt`)
- `TripStatus` (`tripId`, `status`, `delayMinutes`, `note`, `updatedById`, `updatedAt`, `expiresAt`)
- `ShuttleOperator` (`authUserId`, `role`, `createdAt`)
- `ShuttleBoardRow` (DTO)

## Endpoints
- `ShuttleEndpoint`: `ensureUser`, `createRoute`, `createTrip`, `updateTripStatus`, `listBoard`, `watchBoard` (stream)

## How to Run
```powershell
cd campus_shuttle_board
dart pub get
cd campus_shuttle_board_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `campus_shuttle_board_server`, `flutter test` in `campus_shuttle_board_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: live GPS vehicle tracking and seat reservations.
