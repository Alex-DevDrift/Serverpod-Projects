# invoice_maker

An invoice generator for freelancers and small shops with client management, integer-cent line items and tax calculation, paid locking, overdue future calls, and PDF export built with Flutter and Serverpod (free, local-only setup).

## Idea
Create client records and itemized invoices on your own Serverpod server, compute exact integer-cent subtotals/tax/totals, lock paid invoices, flag overdue sent invoices, and export matching PDF bytes.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Client management (`ClientRecord`)
- Server-calculated integer-cent `subtotalCents`, `taxCents`, `totalCents`
- Invoice status flow (`draft` -> `sent` -> `paid` / `overdue`) with paid-invoice locking
- Scheduled `OverdueInvoiceCall` future call for unpaid sent invoices
- Valid `%PDF-1.4` invoice export (`exportPdf`) matching screen totals
- Strict per-user `ownerId` isolation

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Invoices (`InvoiceHomeScreen`)**: Create invoice form, invoice list with calculated totals, and Mark Paid control.

## Models
- `ClientRecord` (`ownerId`, `name`, `email`, `address`, `createdAt`)
- `Invoice` (`ownerId`, `clientId`, `invoiceNumber`, `clientName`, `status`, `taxRatePercent`, `subtotalCents`, `taxCents`, `totalCents`, `dueAt`, `paidAt`, `createdAt`, `updatedAt`)
- `InvoiceItem` (`invoiceId`, `ownerId`, `description`, `quantity`, `unitPriceCents`, `lineTotalCents`)

## Endpoints
- `InvoiceEndpoint`: `createClient`, `listClients`, `createInvoice`, `updateStatus`, `listInvoices`, `listItems`, `exportPdf`

## How to Run
```powershell
cd invoice_maker
dart pub get
cd invoice_maker_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `invoice_maker_server`, `flutter test` in `invoice_maker_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: online payment gateways and automated email sending.
