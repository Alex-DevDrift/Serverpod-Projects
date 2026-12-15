import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shop_stock_manager/screens/stock_home_screen.dart';
import 'package:shop_stock_manager/services/stock_repository.dart';
import 'package:shop_stock_manager/theme/app_theme.dart';
import 'package:shop_stock_manager_client/shop_stock_manager_client.dart';

class _FakeStockRepository implements StockRepository {
  final List<Product> _products = [];
  final _userId = UuidValue.fromString('11111111-1111-4111-8111-111111111111');

  @override
  Future<ShopStaff> ensureStaff() async => ShopStaff(
        id: 1,
        authUserId: _userId,
        role: 'owner',
        createdAt: DateTime.utc(2026, 1, 1),
      );

  @override
  Future<Product> addProduct({
    required String sku,
    required String name,
    required int initialQuantity,
    int reorderLevel = 5,
  }) async {
    final p = Product(
      id: _products.length + 1,
      sku: sku,
      name: name,
      quantity: initialQuantity,
      reorderLevel: reorderLevel,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );
    _products.add(p);
    return p;
  }

  @override
  Future<List<Product>> listProducts({String? query}) async =>
      List.of(_products);

  @override
  Future<Product> adjustStock({
    required int productId,
    required int delta,
    required String reason,
  }) async {
    final idx = _products.indexWhere((p) => p.id == productId);
    _products[idx] = _products[idx].copyWith(
      quantity: _products[idx].quantity + delta,
    );
    return _products[idx];
  }

  @override
  Future<List<Product>> lowStockAlerts() async =>
      _products.where((p) => p.quantity <= p.reorderLevel).toList();
}

void main() {
  testWidgets('Add product and adjust stock', (tester) async {
    final repo = _FakeStockRepository();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: StockHomeScreen(repository: repo),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'SKU'), 'PEN-01');
    await tester.enterText(
      find.widgetWithText(TextField, 'Product name'),
      'Gel Pen',
    );
    await tester.tap(find.text('Save Product'));
    await tester.pumpAndSettle();

    expect(find.text('Gel Pen (PEN-01)'), findsOneWidget);
    expect(find.text('Stock: 10'), findsOneWidget);

    await tester.tap(find.text('-1'));
    await tester.pumpAndSettle();
    expect(find.text('Stock: 9'), findsOneWidget);
  });
}
