import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;
import 'package:url_shortener_client/url_shortener_client.dart';

abstract class LinksRepository {
  Future<void> signOut();
  Future<List<ShortLink>> listLinks();
  Future<ShortLink> createLink(String targetUrl, {String? customSlug});
  Future<LinkStats> getStats(int linkId);
  Future<ShortLink> disableLink(int linkId);
}

class ServerpodLinksRepository implements LinksRepository {
  final Client client;
  ServerpodLinksRepository(this.client);

  @override
  Future<void> signOut() => client.auth.signOutDevice();
  @override
  Future<List<ShortLink>> listLinks() => client.link.list();
  @override
  Future<ShortLink> createLink(String targetUrl, {String? customSlug}) =>
      client.link.create(targetUrl, customSlug: customSlug);
  @override
  Future<LinkStats> getStats(int linkId) => client.link.stats(linkId);
  @override
  Future<ShortLink> disableLink(int linkId) => client.link.disable(linkId);
}
