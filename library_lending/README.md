# library_lending

A library & equipment lending system with transactional copy tracking and scheduled overdue flagging built with Flutter and Serverpod.

## Idea
Members browse and search the catalogue; librarians issue and return items with due dates and track overdue loans.

## Features
- Email/password login + member/librarian roles
- Catalogue search with live available copy counts
- Transactional `issue` and `returnItem` preventing negative availability or duplicate active loans
- Scheduled `OverdueFlagCall` (`FutureCall`) flagging unreturned loans after `dueAt`
- Member borrowing history & librarian overdue desk

## Screens
Login, Catalogue, My Borrowings, Librarian Desk.

## Models
`UserProfile`, `Item`, `Loan`, `OverdueFlagPayload`, `ItemAvailability`.

## Endpoints
`ProfileEndpoint`, `ItemEndpoint` (`create`, `list`), `LoanEndpoint` (`issue`, `returnItem`, `myLoans`, `overdue`).

## How to Run
```powershell
cd "D:\My Projects\ServerPod\library_lending"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `library_lending_server` integration tests (`dart test`): **2/2 passed** (greeting, copies never below zero + duplicate issue rejected + `OverdueFlagCall` + return restoring availability).
  - `library_lending_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (catalogue item availability display).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: fines/payments, barcode scanning, and advance reservations.
