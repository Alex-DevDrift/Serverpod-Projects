import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given StockEndpoint', (sessionBuilder, endpoints) {
    final ownerId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final staffId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final ownerSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        ownerId.toString(),
        <Scope>{},
      ),
    );
    final staffSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        staffId.toString(),
        <Scope>{},
      ),
    );

    test('stock never negative, movements recorded, staff cannot delete', () async {
      final owner = await endpoints.stock.ensureStaff(ownerSession);
      expect(owner.role, 'owner');
      final staff = await endpoints.stock.ensureStaff(staffSession);
      expect(staff.role, 'staff');

      final prod = await endpoints.stock.addProduct(
        ownerSession,
        sku: 'NOTE-A4',
        name: 'A4 Notebook',
        initialQuantity: 6,
        reorderLevel: 3,
      );

      // Stock out cannot go below zero.
      await expectLater(
        endpoints.stock.adjustStock(
          staffSession,
          productId: prod.id!,
          delta: -10,
          reason: 'Oversell check',
        ),
        throwsArgumentError,
      );

      final afterSale = await endpoints.stock.adjustStock(
        staffSession,
        productId: prod.id!,
        delta: -4,
        reason: 'Counter sale',
      );
      expect(afterSale.quantity, 2);

      final alerts = await endpoints.stock.lowStockAlerts(staffSession);
      expect(alerts.map((p) => p.sku), contains('NOTE-A4'));

      final history = await endpoints.stock.listMovements(
        staffSession,
        prod.id!,
      );
      expect(history.length, 2);

      // Staff cannot delete products; owner can.
      await expectLater(
        endpoints.stock.deleteProduct(staffSession, prod.id!),
        throwsException,
      );
      expect(await endpoints.stock.deleteProduct(ownerSession, prod.id!), isTrue);
    });
  });
}
