# room_booking

A study and meeting room booking app with capacity display, transactional clash prevention, approval workflow for restricted rooms, and single-fire reminders built with Flutter and Serverpod (free, local-only setup).

## Idea
Browse rooms with capacities, book time slots with transactional overlap checks, require approver sign-off for restricted rooms, and trigger one-time reminders before approved bookings.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Open vs approval-required rooms (`Room.requiresApproval`)
- Transactional overlap check preventing double-booked approved slots
- Approver-only approval endpoint (`approveBooking`)
- Single-fire `RoomReminderCall` future call

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Rooms & Bookings (`RoomHomeScreen`)**: Room list with Book 1h actions and My Bookings list with Cancel button.

## Models
- `Room` (`name`, `capacity`, `requiresApproval`, `createdAt`)
- `RoomBooking` (`roomId`, `userId`, `roomName`, `purpose`, `startAt`, `endAt`, `status`, `reminderSentAt`, `createdAt`)
- `RoomMember` (`authUserId`, `role`, `createdAt`)

## Endpoints
- `RoomEndpoint`: `ensureMember`, `listRooms`, `bookRoom`, `approveBooking`, `cancelBooking`, `myBookings`

## How to Run
```powershell
cd room_booking
dart pub get
cd room_booking_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `room_booking_server`, `flutter test` in `room_booking_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: recurring room series and external calendar sync.
