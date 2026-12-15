import 'package:bookmark_manager_client/bookmark_manager_client.dart';

abstract class BookmarkRepository {
  Future<List<Bookmark>> listBookmarks({
    String? query,
    bool favouritesOnly = false,
  });
  Future<Bookmark> saveBookmark({
    required String url,
    required String title,
    String collection = 'General',
    List<String> tags = const [],
  });
  Future<Bookmark> checkLinkNow(int bookmarkId);
  Future<bool> deleteBookmark(int bookmarkId);
}

class ServerpodBookmarkRepository implements BookmarkRepository {
  ServerpodBookmarkRepository(this.client);

  final Client client;

  @override
  Future<List<Bookmark>> listBookmarks({
    String? query,
    bool favouritesOnly = false,
  }) =>
      client.bookmark.listBookmarks(
        query: query,
        favouritesOnly: favouritesOnly,
      );

  @override
  Future<Bookmark> saveBookmark({
    required String url,
    required String title,
    String collection = 'General',
    List<String> tags = const [],
  }) =>
      client.bookmark.saveBookmark(
        url: url,
        title: title,
        collection: collection,
        tags: tags,
      );

  @override
  Future<Bookmark> checkLinkNow(int bookmarkId) =>
      client.bookmark.checkLinkNow(bookmarkId);

  @override
  Future<bool> deleteBookmark(int bookmarkId) =>
      client.bookmark.deleteBookmark(bookmarkId);
}
