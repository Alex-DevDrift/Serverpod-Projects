# live_poll

A real-time live polls and quiz app built with Flutter and Serverpod.

## Idea
A host creates a poll or quiz and shares a 6-character room code. Participants join without an account, vote once, and everyone watches result bars update live.

## Features
- Create poll with 2–6 options and optional Quiz mode
- Join by short room code (no participant account required)
- Server-enforced one-vote-per-participant (`Vote` unique index + endpoint check)
- Local vote-count caching (`session.caches.local`)
- Real-time result updates over WebSocket streams (`streamResults`)
- Host closes poll; quiz mode reveals the correct answer upon closing

## Screens
Home, Create Poll, Join with Code, Voting & Live Results, Host Controls.

## Models
`Poll`, `PollOption`, `Participant`, `Vote`, `PollResults`.

## Endpoints
`PollEndpoint`: `create`, `join`, `vote`, `close`, `getResults`, `streamResults`.

## How to Run
```powershell
cd "D:\My Projects\ServerPod\live_poll"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `live_poll_server` integration tests (`dart test`): **3/3 passed** (greeting, wrong code rejection, create + join + vote + live stream update + double-vote rejection + quiz answer reveal on close + closed poll rejection).
  - `live_poll_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (join by code, vote, live result bar update).
- **UNVERIFIED:**
  - Live multi-window GUI run (`serverpod start` / `flutter run`).

## Known Limits
- Out of scope for v1: voter accounts, cross-event leaderboards, payments, and chat.
