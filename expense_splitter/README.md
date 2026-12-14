# expense_splitter

A group expense splitting and debt simplification app built with Flutter and Serverpod.

## Idea
Friends, roommates, or teams create a group, record shared expenses in integer cents/paise, view net balances and simplified "who pays whom" transfers, and record settlements.

## Features
- Email/password login (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Create and join groups with invite codes
- Equal and custom splits stored as integer cents/paise inside database transactions
- Server validation ensuring custom shares sum exactly to the expense total
- Net balance computation and greedy debt simplification ("who pays whom")
- Record settlements and view expense + settlement history

## Screens
Login, Expense Groups, Group Detail (Balances & History), Add Expense.

## Models
`UserProfile`, `ExpenseGroup`, `GroupMember`, `Expense`, `ExpenseShare`, `Settlement`, `MemberBalance`, `SimplifiedTransfer`, `GroupBalancesSummary`, `ExpenseWithShares`.

## Endpoints
`ProfileEndpoint`, `GroupEndpoint`, `ExpenseEndpoint` (`create`, `list`, `balances`, `settle`, `listSettlements`).

## How to Run
```powershell
cd "D:\My Projects\ServerPod\expense_splitter"
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - `expense_splitter_server` integration tests (`dart test`): **4/4 passed** (greeting, equal split rounding + zero-sum balances + settlement clearing debt, custom split sum validation, non-member access rejection).
  - `expense_splitter_flutter` widget test (`flutter test --no-pub`): **1/1 passed** (open group, add expense, view simplified transfer).
- **UNVERIFIED:**
  - Live GUI run (`serverpod start` / `flutter run -d windows`).

## Known Limits
- Out of scope for v1: real payments, multi-currency, and receipt OCR.
