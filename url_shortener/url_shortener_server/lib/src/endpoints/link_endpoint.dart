import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../helpers/url_safety.dart';
import 'profile_endpoint.dart';

class LinkEndpoint extends Endpoint {
  static final _slugRegex = RegExp(r'^[a-zA-Z0-9_-]{3,32}$');
  static const int _maxLinksPerMinute = 10;

  static String _randomSlug() {
    const chars = 'abcdefghjkmnpqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = Random.secure();
    return List.generate(7, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  static String _slugCacheKey(String slug) => 'short_link_$slug';

  static Future<String?> resolveAndRecordClick(
    Session session,
    String slug,
  ) async {
    final cleanSlug = slug.trim();
    if (cleanSlug.isEmpty) return null;

    var link = await session.caches.local.get<ShortLink>(
      _slugCacheKey(cleanSlug),
    );
    link ??= await ShortLink.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(cleanSlug),
    );

    if (link == null || !link.isActive) {
      return null;
    }

    await session.caches.local.put(
      _slugCacheKey(cleanSlug),
      link,
      lifetime: const Duration(minutes: 15),
    );

    await Click.db.insertRow(
      session,
      Click(linkId: link.id!, clickedAt: DateTime.now().toUtc()),
    );
    return link.targetUrl;
  }

  Future<ShortLink> create(
    Session session,
    String targetUrl, {
    String? customSlug,
  }) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final uri = UrlSafety.validateTargetUrl(targetUrl);

    // Rate limit per user per minute.
    final now = DateTime.now().toUtc();
    final windowStart = now.subtract(const Duration(minutes: 1));
    final recentCount = await ShortLink.db.count(
      session,
      where: (t) => t.ownerId.equals(userId) & (t.createdAt > windowStart),
    );
    if (recentCount >= _maxLinksPerMinute) {
      throw Exception('Rate limit exceeded: max $_maxLinksPerMinute links per minute.');
    }

    String slug;
    if (customSlug != null && customSlug.trim().isNotEmpty) {
      slug = customSlug.trim();
      if (!_slugRegex.hasMatch(slug)) {
        throw Exception('Slug must be 3-32 alphanumeric, _ or - characters.');
      }
      final existing = await ShortLink.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(slug),
      );
      if (existing != null) {
        throw Exception('This slug is already taken.');
      }
    } else {
      slug = _randomSlug();
    }

    final created = await ShortLink.db.insertRow(
      session,
      ShortLink(
        slug: slug,
        targetUrl: uri.toString(),
        ownerId: userId,
        isActive: true,
        createdAt: now,
      ),
    );
    await session.caches.local.put(
      _slugCacheKey(slug),
      created,
      lifetime: const Duration(minutes: 15),
    );
    return created;
  }

  Future<List<ShortLink>> list(Session session) async {
    final userId = ProfileEndpoint.requireUserId(session);
    return ShortLink.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
    );
  }

  Future<LinkStats> stats(Session session, int linkId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final link = await ShortLink.db.findById(session, linkId);
    if (link == null || link.ownerId != userId) {
      throw Exception('Link not found.');
    }

    final clicks = await Click.db.find(
      session,
      where: (t) => t.linkId.equals(linkId),
      orderBy: (t) => t.clickedAt,
    );
    final byDay = <String, int>{};
    for (final c in clicks) {
      final d = c.clickedAt.toUtc();
      final ymd =
          '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
      byDay[ymd] = (byDay[ymd] ?? 0) + 1;
    }

    final daily = byDay.entries
        .map((e) => DailyClickCount(dateYmd: e.key, count: e.value))
        .toList()
      ..sort((a, b) => a.dateYmd.compareTo(b.dateYmd));

    return LinkStats(
      link: link,
      totalClicks: clicks.length,
      dailyCounts: daily,
    );
  }

  Future<ShortLink> disable(Session session, int linkId) async {
    final userId = ProfileEndpoint.requireUserId(session);
    final link = await ShortLink.db.findById(session, linkId);
    if (link == null || link.ownerId != userId) {
      throw Exception('Link not found.');
    }
    link.isActive = false;
    final updated = await ShortLink.db.updateRow(session, link);
    await session.caches.local.invalidateKey(_slugCacheKey(link.slug));
    return updated;
  }

  Future<String?> openLink(Session session, String slug) async {
    return resolveAndRecordClick(session, slug);
  }
}
