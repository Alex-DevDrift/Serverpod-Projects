import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../future_calls/expire_listing_call.dart';
import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../helpers/community_auth_helper.dart';

/// Listings CRUD, feed filtering, photo uploads, favourites, and 30-day renewal.
class ListingEndpoint extends Endpoint {
  static const _validStatuses = {
    'active',
    'reserved',
    'sold',
    'claimed',
    'returned',
  };

  void _validateListingFields({
    required String type,
    required String category,
    required String title,
    required String zone,
    required int? price,
    required String? verificationQuestion,
  }) {
    if (!CommunityAuthHelper.allowedTypes.contains(type)) {
      throw Exception('Invalid listing type.');
    }
    if (!CommunityAuthHelper.allowedCategories.contains(category)) {
      throw Exception('Invalid category.');
    }
    if (!CommunityAuthHelper.allowedZones.contains(zone)) {
      throw Exception('Invalid zone.');
    }
    if (title.trim().isEmpty || title.trim().length > 120) {
      throw Exception('Title must be between 1 and 120 characters.');
    }
    if (type == 'sell' && (price == null || price <= 0)) {
      throw Exception('Sell listings must have a price greater than 0.');
    }
    if (type == 'free' && price != 0) {
      throw Exception('Free listings must have price = 0.');
    }
    if (type == 'wanted' && price != null && price < 0) {
      throw Exception('Wanted budget cannot be negative.');
    }
    if ((type == 'lost' || type == 'found') && price != null) {
      throw Exception('Lost and Found listings cannot have a price.');
    }
    if (type == 'found' &&
        (verificationQuestion == null || verificationQuestion.trim().isEmpty)) {
      throw Exception(
        'Found listings require a hidden verification question for claimants.',
      );
    }
  }

  Future<Listing> create(
    Session session,
    int communityId,
    String type,
    String category,
    String title,
    String description,
    int? price,
    String zone,
    String zoneNote, {
    String? verificationQuestion,
  }) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    await CommunityAuthHelper.requireActiveMember(session, communityId, userId);

    _validateListingFields(
      type: type,
      category: category,
      title: title,
      zone: zone,
      price: price,
      verificationQuestion: verificationQuestion,
    );

    final now = DateTime.now().toUtc();
    final expiresAt = now.add(const Duration(days: 30));
    final listing = await Listing.db.insertRow(
      session,
      Listing(
        communityId: communityId,
        ownerId: userId,
        type: type,
        category: category,
        title: title.trim(),
        description: description.trim(),
        price: price,
        zone: zone,
        zoneNote: zoneNote.trim(),
        status: 'active',
        verificationQuestion:
            type == 'found' ? verificationQuestion?.trim() : null,
        expiresAt: expiresAt,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await session.serverpod.futureCalls
        .callWithDelay(const Duration(days: 30))
        .expireListingCall
        .invoke(ExpireListingPayload(listingId: listing.id!));

    return listing;
  }

  Future<ListingPhoto> addPhoto(
    Session session,
    int listingId,
    String mimeType,
    ByteData bytes,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null || listing.ownerId != userId) {
      throw Exception('Listing not found or access denied.');
    }
    if (!CommunityAuthHelper.allowedPhotoMimeTypes.contains(mimeType)) {
      throw Exception('Unsupported image type. Use JPEG, PNG, or WebP.');
    }
    final size = bytes.lengthInBytes;
    if (size <= 0 || size > CommunityAuthHelper.maxPhotoBytes) {
      throw Exception('Image must be between 1 byte and 2 MB.');
    }
    final existingPhotos = await ListingPhoto.db.find(
      session,
      where: (t) => t.listingId.equals(listingId),
    );
    if (existingPhotos.length >= 5) {
      throw Exception('A listing can have at most 5 photos.');
    }

    return ListingPhoto.db.insertRow(
      session,
      ListingPhoto(
        listingId: listingId,
        mimeType: mimeType,
        sizeBytes: size,
        bytes: bytes,
        sortOrder: existingPhotos.length,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<ListingPhoto>> listPhotos(Session session, int listingId) async {
    final userId = session.authenticated?.userIdentifier;
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null) {
      throw Exception('Listing not found.');
    }
    await CommunityAuthHelper.requireCanBrowseCommunity(
      session,
      listing.communityId,
      userId,
    );
    return ListingPhoto.db.find(
      session,
      where: (t) => t.listingId.equals(listingId),
      orderBy: (t) => t.sortOrder,
    );
  }

  Future<List<Listing>> feed(
    Session session,
    int communityId, {
    String? search,
    String? type,
    String? category,
    String sortBy = 'newest',
  }) async {
    final userId = session.authenticated?.userIdentifier;
    await CommunityAuthHelper.requireCanBrowseCommunity(
      session,
      communityId,
      userId,
    );

    final now = DateTime.now().toUtc();
    var whereExpr = Listing.t.communityId.equals(communityId) &
        Listing.t.status.notEquals('removed') &
        Listing.t.status.notEquals('expired') &
        (Listing.t.expiresAt > now);

    if (type != null && type.isNotEmpty) {
      whereExpr = whereExpr & Listing.t.type.equals(type);
    }
    if (category != null && category.isNotEmpty) {
      whereExpr = whereExpr & Listing.t.category.equals(category);
    }
    final cleanSearch = search?.trim() ?? '';
    if (cleanSearch.isNotEmpty) {
      final pattern = '%$cleanSearch%';
      whereExpr = whereExpr &
          (Listing.t.title.ilike(pattern) |
              Listing.t.description.ilike(pattern));
    }

    final results = await Listing.db.find(
      session,
      where: (_) => whereExpr,
      orderByList: (t) {
        if (sortBy == 'priceAsc') {
          return [t.price.asc(), t.createdAt.desc()];
        }
        if (sortBy == 'priceDesc') {
          return [t.price.desc(), t.createdAt.desc()];
        }
        return [t.createdAt.desc()];
      },
    );

    return results;
  }

  Future<Listing> getById(Session session, int listingId) async {
    final userId = session.authenticated?.userIdentifier;
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null || listing.status == 'removed') {
      throw Exception('Listing not found.');
    }
    await CommunityAuthHelper.requireCanBrowseCommunity(
      session,
      listing.communityId,
      userId,
    );
    return listing;
  }

  Future<Listing> update(
    Session session,
    int listingId,
    String title,
    String description,
    int? price,
    String zone,
    String zoneNote,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final existing = await Listing.db.findById(session, listingId);
    if (existing == null || existing.ownerId != userId) {
      throw Exception('Listing not found or access denied.');
    }
    await CommunityAuthHelper.requireActiveMember(
      session,
      existing.communityId,
      userId,
    );

    _validateListingFields(
      type: existing.type,
      category: existing.category,
      title: title,
      zone: zone,
      price: price,
      verificationQuestion: existing.verificationQuestion,
    );

    existing.title = title.trim();
    existing.description = description.trim();
    existing.price = price;
    existing.zone = zone;
    existing.zoneNote = zoneNote.trim();
    existing.updatedAt = DateTime.now().toUtc();
    return Listing.db.updateRow(session, existing);
  }

  Future<Listing> updateStatus(
    Session session,
    int listingId,
    String status,
  ) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    if (!_validStatuses.contains(status)) {
      throw Exception('Invalid listing status.');
    }
    final existing = await Listing.db.findById(session, listingId);
    if (existing == null || existing.ownerId != userId) {
      throw Exception('Listing not found or access denied.');
    }
    existing.status = status;
    existing.updatedAt = DateTime.now().toUtc();
    return Listing.db.updateRow(session, existing);
  }

  Future<Listing> renew(Session session, int listingId) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final existing = await Listing.db.findById(session, listingId);
    if (existing == null || existing.ownerId != userId) {
      throw Exception('Listing not found or access denied.');
    }
    if (existing.status == 'removed') {
      throw Exception('Removed listings cannot be renewed.');
    }
    final now = DateTime.now().toUtc();
    existing.status = 'active';
    existing.expiresAt = now.add(const Duration(days: 30));
    existing.updatedAt = now;
    final updated = await Listing.db.updateRow(session, existing);

    await session.serverpod.futureCalls
        .callWithDelay(const Duration(days: 30))
        .expireListingCall
        .invoke(ExpireListingPayload(listingId: updated.id!));
    return updated;
  }

  Future<bool> delete(Session session, int listingId) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final existing = await Listing.db.findById(session, listingId);
    if (existing == null || existing.ownerId != userId) {
      throw Exception('Listing not found or access denied.');
    }
    await ListingPhoto.db.deleteWhere(
      session,
      where: (t) => t.listingId.equals(listingId),
    );
    await Favourite.db.deleteWhere(
      session,
      where: (t) => t.listingId.equals(listingId),
    );
    await Listing.db.deleteRow(session, existing);
    return true;
  }

  Future<List<Listing>> listMyListings(Session session) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    return Listing.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.updatedAt.desc()],
    );
  }

  Future<bool> toggleFavourite(Session session, int listingId) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null || listing.status == 'removed') {
      throw Exception('Listing not found.');
    }
    await CommunityAuthHelper.requireActiveMember(
      session,
      listing.communityId,
      userId,
    );

    final existing = await Favourite.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId) & t.listingId.equals(listingId),
    );
    if (existing != null) {
      await Favourite.db.deleteRow(session, existing);
      return false;
    }
    await Favourite.db.insertRow(
      session,
      Favourite(
        userId: userId,
        listingId: listingId,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return true;
  }

  Future<List<Listing>> listSaved(Session session) async {
    final userId = CommunityAuthHelper.requireUserId(session);
    final favs = await Favourite.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (favs.isEmpty) return [];
    final ids = favs.map((f) => f.listingId).toSet();
    return Listing.db.find(
      session,
      where: (t) => t.id.inSet(ids) & t.status.notEquals('removed'),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }
}
