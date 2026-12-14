# notes_sync

A personal notes app with login and server-backed sync built with Flutter and Serverpod (free, local-only setup).

## Idea
Your notes are stored in a local PostgreSQL database via Serverpod and stay synced across devices/windows on refresh.

## Features
- Email/password registration and login (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Create, edit, and delete notes
- Pin important notes to the top
- Search notes by title or body (case-insensitive)
- User profile display name management
- Strict server-side ownership enforcement on every endpoint

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in and registration card.
- **Notes List (`NotesHomeScreen` - Notes tab)**: Synced notes list with pinned badges, refresh button, and clean empty state.
- **Note Editor (`NoteEditorScreen`)**: Create/edit title and body, toggle pin, save, or delete with confirmation.
- **Search (`NotesHomeScreen` - Search tab)**: Keyword search across title and body.
- **Profile (`NotesHomeScreen` - Profile tab)**: View member ID, update display name, and sign out.

## Models
- `UserProfile` (`userId`, `displayName`, `createdAt`, `updatedAt`)
- `Note` (`ownerId`, `title`, `body`, `pinned`, `createdAt`, `updatedAt`)

## Endpoints
- `ProfileEndpoint` (`requireLogin = true`): `getProfile`, `updateProfile`
- `NoteEndpoint` (`requireLogin = true`): `create`, `getById`, `update`, `delete`, `list`, `search`

## How to Run
```powershell
cd "D:\My Projects\ServerPod\notes_sync"
serverpod start
```
Or run the server and Flutter app separately:
```powershell
cd "D:\My Projects\ServerPod\notes_sync\notes_sync_server"
dart bin/main.dart --apply-migrations
```

## Verified vs UNVERIFIED
- **Verified:**
  - Serverpod code generation (`serverpod generate`) and database migrations (`serverpod create-migration`).
  - `notes_sync_server` integration tests (`dart test`): 5/5 passing against embedded PostgreSQL (greeting, unauthenticated rejection, profile create/update, note CRUD + pin ordering + search, and User A vs User B ID-guessing isolation).
  - `notes_sync_flutter` widget test (`flutter test --no-pub`): empty state, create note, pin note, search, and profile display.
- **UNVERIFIED:**
  - Full interactive GUI run across two simultaneous live browser/desktop windows (`serverpod start` / `flutter run -d chrome` or `windows`, which requires Windows Developer Mode for plugin symlinks).

## Known Limits
- Out of scope for v1: note sharing, folders, rich text, file attachments, and tags.
- Sync is pull-on-refresh / after-edit rather than a real-time WebSocket stream.
