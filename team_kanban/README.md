# team_kanban

A shared real-time Kanban board built with Flutter and Serverpod.

## Idea
Teams create boards with invite codes, organize cards across columns, move cards, and see changes live across connected clients.

## Features
- Email/password login + board invite codes
- Default (`To Do`, `Doing`, `Done`) and custom columns
- Cards with title, description, assignee, due date, and persisted sort order
- Real-time board snapshot stream (`streamBoard`)
- Card comments for board members

## Screens
Login, Boards, Board View.

## Models
`UserProfile`, `Board`, `BoardMember`, `BoardColumn`, `BoardCard`, `CardComment`, `BoardSnapshot`.

## Endpoints
`ProfileEndpoint`, `BoardEndpoint`, `CardEndpoint`.

## How to Run
```powershell
cd "D:\My Projects\ServerPod\team_kanban"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `team_kanban_server` integration tests (`dart test`): **2/2 passed** (greeting, live board stream + move card order persistence + comments + non-member rejection).
  - `team_kanban_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (open board and move card between columns).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: file attachments, automation rules, and time tracking.
