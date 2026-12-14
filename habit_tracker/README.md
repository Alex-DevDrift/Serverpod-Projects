# habit_tracker

A daily habit tracker with server-computed streaks and persisted reminders built with Flutter and Serverpod.

## Idea
Track daily habits, check in each day, view 7-day progress and streaks, and receive server-scheduled in-app reminders that persist across server restarts.

## Features
- Email/password login (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Create, update, and delete habits with daily target and optional `HH:mm` reminder time
- Daily check-in (`done` / `not done`)
- Current streak and best streak computed on the server across month boundaries and missed days
- Weekly 7-day completion view
- Persisted Serverpod `FutureCall` reminders (`HabitReminderCall`) shown as dismissible in-app reminders

## Screens
Login, Today, Habit Detail, Weekly View, Create Habit, Profile.

## Models
`UserProfile`, `Habit`, `CheckIn`, `DueReminder`, `ReminderPayload`, `HabitStreakSummary`.

## Endpoints
`ProfileEndpoint`, `HabitEndpoint` (`create`, `update`, `delete`, `checkIn`, `listToday`, `streaks`, `listDueReminders`, `dismissReminder`).

## How to Run
```powershell
cd "D:\My Projects\ServerPod\habit_tracker"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `habit_tracker_server` integration tests (`dart test`): **5/5 passed** (greeting, unauthenticated rejection, streak math across month boundaries & missed days, user isolation on habits/check-ins, and `HabitReminderCall` due reminder creation + dismissal).
  - `habit_tracker_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (create habit, check in today, streak update).
- **UNVERIFIED:**
  - Live server process restart test (`serverpod start`, stop, restart) and live GUI run.

## Known Limits
- Out of scope for v1: social challenges, wearable sync, push notifications, and payments.
