# budget_tracker

An income and expense tracker with monthly category budgets, over-limit warnings, integer cents/paise accounting, and CSV export built with Flutter and Serverpod (free, local-only setup).

## Idea
Track monthly income and expenses per category using exact integer cents/paise, set monthly category spending limits with over-budget alerts, and export monthly records to CSV.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Income and expense categories
- Exact integer `amountCents` / `limitCents` storage (no floating-point rounding drift)
- Monthly budget limits with over-limit category flagging
- Monthly CSV export (`exportCsv`)
- Strict per-user `ownerId` isolation

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Budget Home (`BudgetHomeScreen`)**: Monthly income/expense/net summary, amber over-budget banner, integer-cents entry form, and entry history.

## Models
- `Category` (`ownerId`, `name`, `kind`, `createdAt`)
- `BudgetEntry` (`ownerId`, `categoryId`, `kind`, `amountCents`, `note`, `occurredAt`, `createdAt`)
- `Budget` (`ownerId`, `categoryId`, `year`, `month`, `limitCents`, `updatedAt`)
- `MonthlySummary` (`year`, `month`, `totalIncomeCents`, `totalExpenseCents`, `netCents`, `overBudgetCategories`)

## Endpoints
- `BudgetEndpoint`: `createCategory`, `listCategories`, `setMonthlyBudget`, `addEntry`, `listEntries`, `monthlySummary`, `exportCsv`

## How to Run
```powershell
cd budget_tracker
dart pub get
cd budget_tracker_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `budget_tracker_server`, `flutter test` in `budget_tracker_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: multi-currency conversion and bank feed imports.
