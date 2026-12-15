# flashcards_srs

A spaced-repetition flashcards app with decks, cards, due-only review sessions, SRS interval grading, and independent deck sharing by code built with Flutter and Serverpod (free, local-only setup).

## Idea
Create flashcard decks, study only due cards, schedule next review intervals (`again`, `hard`, `good`, `easy`) on the server, and share decks by code so learners get an independent personal copy.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Deck and card management (`DeckEndpoint`)
- Due-card filtering (`listDueCards`) and SRS interval grading (`gradeCard`)
- Review history logging (`Review`)
- Share-code deck import creating an independent copy for the recipient

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Decks & Study (`FlashcardsHomeScreen`)**: Deck creation/list, due-card study session with Show Answer + grading buttons, and Add Card form.

## Models
- `Deck` (`ownerId`, `title`, `shareCode`, `createdAt`)
- `FlashCard` (`deckId`, `ownerId`, `front`, `back`, `intervalDays`, `dueAt`, `createdAt`)
- `Review` (`cardId`, `ownerId`, `grade`, `nextIntervalDays`, `reviewedAt`)

## Endpoints
- `DeckEndpoint`: `createDeck`, `listDecks`, `addCard`, `shareDeck`, `importDeckByCode`
- `StudyEndpoint`: `listDueCards`, `gradeCard`

## How to Run
```powershell
cd flashcards_srs
dart pub get
cd flashcards_srs_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `flashcards_srs_server`, `flutter test` in `flashcards_srs_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: audio pronunciation clips and LaTeX rendering.
