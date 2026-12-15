# shop_stock_manager

A small-shop inventory manager for products, stock in/out adjustments, low-stock alerts, search, and audit history built with Flutter and Serverpod (free, local-only setup).

## Idea
Track shop SKUs and quantities in transactional PostgreSQL tables, prevent negative stock balances, record every stock movement with actor and reason, flag low-stock items, and restrict product deletion to shop owners.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Role-based shop staff (`owner` vs `staff`)
- Product/SKU creation and search
- Transactional stock in/out (`adjustStock`) rejecting negative stock
- Full `StockMovement` audit log
- Low-stock alerts (`quantity <= reorderLevel`)

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Inventory (`StockHomeScreen`)**: Amber low-stock alert banner, Add Product card, search bar, and +/-1 stock controls.

## Models
- `Product` (`sku`, `name`, `quantity`, `reorderLevel`, `createdAt`, `updatedAt`)
- `StockMovement` (`productId`, `actorId`, `delta`, `resultingQuantity`, `reason`, `createdAt`)
- `ShopStaff` (`authUserId`, `role`, `createdAt`)

## Endpoints
- `StockEndpoint`: `ensureStaff`, `addProduct`, `listProducts`, `adjustStock`, `listMovements`, `lowStockAlerts`, `deleteProduct`

## How to Run
```powershell
cd shop_stock_manager
dart pub get
cd shop_stock_manager_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `shop_stock_manager_server`, `flutter test` in `shop_stock_manager_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: barcode scanning, supplier purchase orders, and multi-warehouse transfers.
