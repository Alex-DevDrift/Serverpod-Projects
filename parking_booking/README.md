# parking_booking

A parking slot booking app by zone and time window with transactional double-booking prevention, cancellation, and no-show expiry built with Flutter and Serverpod (free, local-only setup).

## Idea
View available parking slots by zone, book a non-overlapping time window inside a database transaction, cancel to free the slot immediately, and expire unchecked-in bookings via future calls.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Parking slot listing by zone (`ParkingSlot`)
- Transactional overlap check preventing double-booking
- Immediate slot release on user cancellation
- No-show expiry future call (`NoShowExpiryCall`)

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Parking Home (`ParkingHomeScreen`)**: Zone slot list with 2h booking button and My Bookings cancellation controls.

## Models
- `ParkingSlot` (`code`, `zone`, `isActive`, `createdAt`)
- `Booking` (`slotId`, `userId`, `slotCode`, `vehiclePlate`, `startAt`, `endAt`, `status`, `checkedInAt`, `createdAt`)

## Endpoints
- `ParkingEndpoint`: `listSlots`, `addSlot`, `bookSlot`, `cancelBooking`, `myBookings`

## How to Run
```powershell
cd parking_booking
dart pub get
cd parking_booking_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `parking_booking_server`, `flutter test` in `parking_booking_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: ANPR camera integration and EV charger metering.
