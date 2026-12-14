# club_events

Club events publishing, capacity-enforced RSVPs, automatic waitlist promotion, and scheduled reminders built with Flutter and Serverpod.

## Idea
Clubs and teams publish upcoming events; members RSVP; full events waitlist people and automatically promote the next person when a seat frees.

## Features
- Email/password login + member/organiser roles
- Create events with title, optional photo (JPEG/PNG/WebP), venue zone, start/end times, and capacity
- Browse upcoming events (past events automatically excluded)
- Transactional RSVP with capacity enforcement, double-RSVP rejection, and automatic waitlist promotion on cancellation
- Organiser-only attendee list
- Scheduled pre-event `FutureCall` reminders shown in-app

## Screens
Login, Upcoming Events, Create Event, My RSVPs, Profile.

## Models
`UserProfile`, `Event`, `Rsvp`, `EventReminder`, `EventReminderPayload`, `EventSummary`.

## Endpoints
`ProfileEndpoint`, `EventEndpoint` (`create`, `listUpcoming`, `myRsvps`, `rsvp`, `cancelRsvp`, `attendees`, `listReminders`, `dismissReminder`).

## How to Run
```powershell
cd "D:\My Projects\ServerPod\club_events"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `club_events_server` integration tests (`dart test`): **2/2 passed** (greeting, capacity enforcement + waitlist promotion on cancel + double-RSVP rejection + past event filtering + `EventReminderCall` reminder creation).
  - `club_events_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (upcoming event RSVP flow).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: ticket payments, QR entry, and push notifications.
