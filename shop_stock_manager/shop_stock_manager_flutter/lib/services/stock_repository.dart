import 'package:shop_stock_manager_client/shop_stock_manager_client.dart';

abstract class StockRepository {
  Future<ShopStaff> ensureStaff();
  Future<List<Product>> listProducts({String? query});
  Future<Product> addProduct({
    required String sku,
    required String name,
    required int initialQuantity,
    int reorderLevel = 5,
  });
  Future<Product> adjustStock({
    required int productId,
    required int delta,
    required String reason,
  });
  Future<List<Product>> lowStockAlerts();
}

class ServerpodStockRepository implements StockRepository {
  ServerpodStockRepository(this.client);

  final Client client;

  @override
  Future<ShopStaff> ensureStaff() => client.stock.ensureStaff();

  @override
  Future<List<Product>> listProducts({String? query}) =>
      client.stock.listProducts(query: query);

  @override
  Future<Product> addProduct({
    required String sku,
    required String name,
    required int initialQuantity,
    int reorderLevel = 5,
  }) =>
      client.stock.addProduct(
        sku: sku,
        name: name,
        initialQuantity: initialQuantity,
        reorderLevel: reorderLevel,
      );

  @override
  Future<Product> adjustStock({
    required int productId,
    required int delta,
    required String reason,
  }) =>
      client.stock.adjustStock(
        productId: productId,
        delta: delta,
        reason: reason,
      );

  @override
  Future<List<Product>> lowStockAlerts() => client.stock.lowStockAlerts();
}
