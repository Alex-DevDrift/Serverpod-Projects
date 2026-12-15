# workout_log

A workout tracker for logging exercises, sets, reps, and weights with personal record detection and weekly volume summaries built with Flutter and Serverpod (free, local-only setup).

## Idea
Log strength and fitness workouts on your own Serverpod server, automatically detect new personal records only when a lift strictly beats the previous best weight, and track 7-day volume and streaks.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Exercise library and workout session logging
- Server-enforced PR detection (`weightKg > bestWeightKg`)
- Weekly volume, set count, PR count, and day streak summary
- Strict per-user `ownerId` isolation

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Workout Home (`WorkoutHomeScreen`)**: 7-day summary card, quick set logger with PR banner, and exercise PR list.

## Models
- `Exercise` (`ownerId`, `name`, `muscleGroup`, `bestWeightKg`, `createdAt`)
- `Workout` (`ownerId`, `title`, `performedAt`, `totalVolumeKg`, `createdAt`)
- `WorkoutSet` (`workoutId`, `exerciseId`, `ownerId`, `exerciseName`, `reps`, `weightKg`, `isPersonalRecord`, `createdAt`)
- `WeeklySummary` (`workoutCount`, `totalSets`, `totalVolumeKg`, `personalRecordsCount`, `currentStreakDays`)

## Endpoints
- `WorkoutEndpoint`: `createExercise`, `listExercises`, `startWorkout`, `logSet`, `listWorkouts`, `weeklySummary`

## How to Run
```powershell
cd workout_log
dart pub get
cd workout_log_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `workout_log_server`, `flutter test` in `workout_log_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: rest timers, plate calculators, and social leaderboards.
