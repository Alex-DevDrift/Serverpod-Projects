import 'package:snippet_vault_client/snippet_vault_client.dart';

abstract class SnippetRepository {
  Future<List<Snippet>> listSnippets({
    String? query,
    bool favouritesOnly = false,
  });
  Future<Snippet> createSnippet({
    required String title,
    required String language,
    required String code,
    required List<String> tags,
  });
  Future<Snippet> toggleFavourite(int snippetId);
}

class ServerpodSnippetRepository implements SnippetRepository {
  ServerpodSnippetRepository(this.client);

  final Client client;

  @override
  Future<List<Snippet>> listSnippets({
    String? query,
    bool favouritesOnly = false,
  }) =>
      client.snippet.listSnippets(
        query: query,
        favouritesOnly: favouritesOnly,
      );

  @override
  Future<Snippet> createSnippet({
    required String title,
    required String language,
    required String code,
    required List<String> tags,
  }) =>
      client.snippet.createSnippet(
        title: title,
        language: language,
        code: code,
        tags: tags,
      );

  @override
  Future<Snippet> toggleFavourite(int snippetId) =>
      client.snippet.toggleFavourite(snippetId);
}
