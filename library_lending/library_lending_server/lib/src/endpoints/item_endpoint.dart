import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'profile_endpoint.dart';

class ItemEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<Item> create(
    Session session,
    String title,
    String category,
    String description,
    int totalCopies,
  ) async {
    final userId = ProfileEndpoint.requireUserId(session);
    await ProfileEndpoint.requireLibrarian(session, userId);

    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty || cleanTitle.length > 140) {
      throw Exception('Title must be between 1 and 140 characters.');
    }
    if (totalCopies < 1) {
      throw Exception('Total copies must be at least 1.');
    }

    return Item.db.insertRow(
      session,
      Item(
        title: cleanTitle,
        category: category.trim().isEmpty ? 'Book' : category.trim(),
        description: description.trim(),
        totalCopies: totalCopies,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<ItemAvailability>> list(
    Session session, {
    String? search,
  }) async {
    ProfileEndpoint.requireUserId(session);
    final cleanSearch = search?.trim() ?? '';
    final items = await Item.db.find(
      session,
      where: cleanSearch.isEmpty
          ? null
          : (t) =>
              t.title.ilike('%$cleanSearch%') |
              t.category.ilike('%$cleanSearch%'),
      orderBy: (t) => t.title,
    );

    final activeLoans = await Loan.db.find(
      session,
      where: (t) => t.returnedAt.equals(null),
    );
    final countByItem = <int, int>{};
    for (final l in activeLoans) {
      countByItem[l.itemId] = (countByItem[l.itemId] ?? 0) + 1;
    }

    return items.map((item) {
      final active = countByItem[item.id!] ?? 0;
      final avail = item.totalCopies - active;
      return ItemAvailability(
        item: item,
        availableCopies: avail < 0 ? 0 : avail,
        activeLoans: active,
      );
    }).toList();
  }
}
