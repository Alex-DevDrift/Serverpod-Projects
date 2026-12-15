import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class StockEndpoint extends Endpoint {
  Future<ShopStaff> ensureStaff(Session session) async {
    final userId = requireAuthUserId(session);
    final existing = await ShopStaff.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (existing != null) return existing;

    final total = await ShopStaff.db.count(session);
    return ShopStaff.db.insertRow(
      session,
      ShopStaff(
        authUserId: userId,
        role: total == 0 ? 'owner' : 'staff',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<Product> addProduct(
    Session session, {
    required String sku,
    required String name,
    required int initialQuantity,
    int reorderLevel = 5,
  }) async {
    final userId = requireAuthUserId(session);
    await ensureStaff(session);
    if (initialQuantity < 0 || reorderLevel < 0) {
      throw ArgumentError('Quantities cannot be negative.');
    }
    final cleanSku = sku.trim().toUpperCase();
    final cleanName = name.trim();
    if (cleanSku.isEmpty || cleanName.isEmpty) {
      throw ArgumentError('SKU and name are required.');
    }

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final prod = await Product.db.insertRow(
        session,
        Product(
          sku: cleanSku,
          name: cleanName,
          quantity: initialQuantity,
          reorderLevel: reorderLevel,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      if (initialQuantity > 0) {
        await StockMovement.db.insertRow(
          session,
          StockMovement(
            productId: prod.id!,
            actorId: userId,
            delta: initialQuantity,
            resultingQuantity: initialQuantity,
            reason: 'Initial stock',
            createdAt: now,
          ),
          transaction: transaction,
        );
      }
      return prod;
    });
  }

  Future<List<Product>> listProducts(Session session, {String? query}) async {
    await ensureStaff(session);
    final all = await Product.db.find(
      session,
      orderByList: (t) => [t.name.asc()],
    );
    final q = query?.trim().toLowerCase() ?? '';
    if (q.isEmpty) return all;
    return all
        .where((p) =>
            p.name.toLowerCase().contains(q) || p.sku.toLowerCase().contains(q))
        .toList();
  }

  Future<Product> adjustStock(
    Session session, {
    required int productId,
    required int delta,
    required String reason,
  }) async {
    final userId = requireAuthUserId(session);
    await ensureStaff(session);
    if (delta == 0) {
      throw ArgumentError('Stock adjustment delta cannot be zero.');
    }

    return session.db.transaction((transaction) async {
      final prod = await Product.db.findById(
        session,
        productId,
        transaction: transaction,
      );
      if (prod == null) throw Exception('Product not found.');

      final nextQty = prod.quantity + delta;
      if (nextQty < 0) {
        throw ArgumentError('Stock cannot go below zero.');
      }

      final now = DateTime.now().toUtc();
      final updated = await Product.db.updateRow(
        session,
        prod.copyWith(quantity: nextQty, updatedAt: now),
        transaction: transaction,
      );
      await StockMovement.db.insertRow(
        session,
        StockMovement(
          productId: productId,
          actorId: userId,
          delta: delta,
          resultingQuantity: nextQty,
          reason: reason.trim().isEmpty ? 'Stock adjustment' : reason.trim(),
          createdAt: now,
        ),
        transaction: transaction,
      );
      return updated;
    });
  }

  Future<List<StockMovement>> listMovements(
    Session session,
    int productId,
  ) async {
    await ensureStaff(session);
    return StockMovement.db.find(
      session,
      where: (t) => t.productId.equals(productId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<List<Product>> lowStockAlerts(Session session) async {
    await ensureStaff(session);
    final all = await Product.db.find(session);
    return all.where((p) => p.quantity <= p.reorderLevel).toList();
  }

  Future<bool> deleteProduct(Session session, int productId) async {
    final userId = requireAuthUserId(session);
    final staff = await ensureStaff(session);
    if (staff.role != 'owner') {
      throw Exception('Only shop owners can delete products.');
    }
    final prod = await Product.db.findById(session, productId);
    if (prod == null) throw Exception('Product not found.');
    await Product.db.deleteRow(session, prod);
    return true;
  }
}
