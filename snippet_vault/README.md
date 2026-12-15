# snippet_vault

A private-by-default code snippet vault with language/tags, full-text search, copy button, favourites, and revocable read-only share links built with Flutter and Serverpod (free, local-only setup).

## Idea
Save code snippets with language and tags on your own Serverpod server, search across title/tags/code, copy to clipboard, and optionally generate or revoke read-only share tokens.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Snippet CRUD (`SnippetEndpoint`) with owner-only edit/delete
- Language and normalized tag storage (`Tag`)
- Search across title, tags, and code
- Favourites toggle and copy-to-clipboard button
- Revocable read-only share links (`shareSnippet`, `unshareSnippet`, `getSharedSnippet`)

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Vault (`SnippetHomeScreen`)**: Save snippet card, search bar, and snippet list with copy action.

## Models
- `Snippet` (`ownerId`, `title`, `language`, `code`, `tagsCsv`, `isFavourite`, `shareToken`, `createdAt`, `updatedAt`)
- `Tag` (`ownerId`, `name`)

## Endpoints
- `SnippetEndpoint`: `createSnippet`, `updateSnippet`, `listSnippets`, `toggleFavourite`, `shareSnippet`, `unshareSnippet`, `getSharedSnippet`

## How to Run
```powershell
cd snippet_vault
dart pub get
cd snippet_vault_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `snippet_vault_server`, `flutter test` in `snippet_vault_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: multi-file gists and syntax-highlighted editor themes.
