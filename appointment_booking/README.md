# appointment_booking

Clash-free appointment booking with UTC storage, transactional slot locking, and scheduled reminders built with Flutter and Serverpod.

## Idea
Providers publish weekly availability rules; users browse generated slots in local time and book, cancel, or reschedule with server-enforced conflict prevention.

## Features
- Email/password login (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Provider profile & weekly availability rules (`weekday`, `startMinute`, `endMinute`, `slotMinutes`)
- UTC storage with local timezone display
- Transactional booking & rescheduling re-checking slot availability inside the DB transaction
- Rejects past slots; cancelled slots become immediately bookable again
- Pre-appointment `FutureCall` reminders (`AppointmentReminderCall`)

## Screens
Login, Providers, Provider Slots, My Appointments, Provider Schedule.

## Models
`UserProfile`, `Provider`, `AvailabilityRule`, `Appointment`, `AppointmentReminder`, `AppointmentReminderPayload`, `TimeSlot`.

## Endpoints
`ProfileEndpoint`, `ProviderEndpoint`, `AppointmentEndpoint` (`slots`, `book`, `cancel`, `reschedule`, `myAppointments`, `providerSchedule`, `listReminders`, `dismissReminder`).

## How to Run
```powershell
cd "D:\My Projects\ServerPod\appointment_booking"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `appointment_booking_server` integration tests (`dart test`): **2/2 passed** (greeting, concurrent booking clash prevention + cancel freeing slot + past slot rejection + `AppointmentReminderCall` reminder creation).
  - `appointment_booking_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (view provider slots and book appointment).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: payments, video calls, and external calendar sync.
