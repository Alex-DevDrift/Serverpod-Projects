# timetable_planner

A weekly class and work timetable planner with clash detection, today view, and server-scheduled reminders built with Flutter and Serverpod (free, local-only setup).

## Idea
Manage recurring weekly timetable entries on your own Serverpod server, detect overlapping time slots automatically, view today's schedule, and schedule single-fire reminders before classes.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Recurring weekly entries by day of week and start/end time
- Server-side overlap/clash detection (rejects clashes by default or flags them when allowed)
- Today view and full weekly schedule view
- One-time class reminder future call (`ClassReminderCall`)
- Strict per-user `ownerId` isolation on every endpoint

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Today (`TimetableHomeScreen` - Today tab)**: Classes for the current day with clean empty state.
- **Week (`TimetableHomeScreen` - Week tab)**: Full sorted weekly timetable with delete actions.
- **Add Class (`TimetableHomeScreen` - Add Class tab)**: Create entry form with amber overlap warning banner.
- **Reminders (`TimetableHomeScreen` - Reminders tab)**: Fired reminder log.

## Models
- `Timetable` (`ownerId`, `title`, `semesterLabel`, `createdAt`, `updatedAt`)
- `TimetableEntry` (`timetableId`, `ownerId`, `subject`, `location`, `dayOfWeek`, `startMinutes`, `endMinutes`, `reminderMinutesBefore`, `reminderSentAt`, `createdAt`)
- `TimetableEntryResult` (`entry`, `hasOverlap`, `overlappingSubjects`)

## Endpoints
- `TimetableEndpoint`: `getOrCreateDefaultTimetable`, `addEntry`, `listWeek`, `listToday`, `deleteEntry`, `listDueReminders`

## How to Run
```powershell
cd timetable_planner
dart pub get
cd timetable_planner_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `timetable_planner_server`, `flutter test` in `timetable_planner_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: push notifications, calendar ICS export, and shared team timetables.
