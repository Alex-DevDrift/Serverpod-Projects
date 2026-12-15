# plant_care

A plant care tracker with watering schedules, server-scheduled reminders, care logs, and photo timelines built with Flutter and Serverpod (free, local-only setup).

## Idea
Track your plants, schedule recurring watering intervals with `WateringReminderCall`, log care events, record growth photos, and list overdue plants first.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Plant profiles with custom watering intervals
- Overdue-first plant sorting (`nextWateringAt.asc()`)
- Watering action resetting due date and logging `CareLog`
- Validated photo timeline (`PlantPhoto`, ordered chronologically)
- `WateringReminderCall` future call

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Plants (`PlantHomeScreen`)**: Add Plant form and plant list with Water button.

## Models
- `Plant` (`ownerId`, `name`, `species`, `wateringIntervalDays`, `nextWateringAt`, `reminderDue`, `createdAt`)
- `CareLog` (`plantId`, `ownerId`, `action`, `note`, `loggedAt`)
- `PlantPhoto` (`plantId`, `ownerId`, `mimeType`, `bytesBase64`, `caption`, `takenAt`)

## Endpoints
- `PlantEndpoint`: `addPlant`, `listPlants`, `waterPlant`, `addPhoto`, `listPhotoTimeline`

## How to Run
```powershell
cd plant_care
dart pub get
cd plant_care_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `plant_care_server`, `flutter test` in `plant_care_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: weather-based watering adjustments and shared household gardens.
