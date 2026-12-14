import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'api_provider_client.dart';
import 'auth_helper.dart';
import 'text_search_engine.dart';

class SearchEndpoint extends Endpoint {
  Future<List<SearchHit>> search(
    Session session,
    String query, {
    int limit = 8,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanQuery = query.trim();
    if (cleanQuery.isEmpty) {
      return const [];
    }
    final clampedLimit = limit.clamp(1, 25);

    final docs = await NoteDocument.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
    );
    if (docs.isEmpty) return const [];

    final docTitleById = <int, String>{
      for (final d in docs)
        if (d.id != null) d.id!: d.title,
    };

    final chunks = await NoteChunk.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
    );
    if (chunks.isEmpty) return const [];

    final queryTokens = TextSearchEngine.tokenize(cleanQuery);
    final queryEmbedding = TextSearchEngine.computeEmbedding(cleanQuery);

    final hits = <SearchHit>[];
    for (final chunk in chunks) {
      final docTitle = docTitleById[chunk.documentId];
      if (docTitle == null) continue;

      final chunkEmbedding = TextSearchEngine.decodeEmbedding(
        chunk.embeddingJson,
      );
      final scored = TextSearchEngine.scoreChunk(
        queryTokens: queryTokens,
        queryEmbedding: queryEmbedding,
        chunkContent: chunk.content,
        chunkEmbedding: chunkEmbedding,
      );

      if (scored.score > 0.08 || scored.matchedTerms.isNotEmpty) {
        hits.add(
          SearchHit(
            documentId: chunk.documentId,
            documentTitle: docTitle,
            chunkId: chunk.id ?? 0,
            chunkIndex: chunk.chunkIndex,
            content: chunk.content,
            score: double.parse(scored.score.toStringAsFixed(4)),
            matchedTerms: scored.matchedTerms,
          ),
        );
      }
    }

    hits.sort((a, b) => b.score.compareTo(a.score));
    return hits.take(clampedLimit).toList();
  }

  Future<AskResult> ask(Session session, String question) async {
    final userId = requireAuthUserId(session);
    final cleanQuestion = question.trim();
    if (cleanQuestion.isEmpty || cleanQuestion.length > 500) {
      throw ArgumentError('Question must be between 1 and 500 characters.');
    }

    final hits = await search(session, cleanQuestion, limit: 5);
    final activeProvider = await ApiProviderConfig.db.findFirstRow(
      session,
      where: (t) => t.ownerId.equals(userId) & t.isActive.equals(true),
    );

    String mode = 'local_semantic_search';
    String summary;
    if (hits.isEmpty) {
      summary =
          'No matching chunks were found in your uploaded notes. '
          'Try uploading relevant notes or rephrasing your keywords.';
    } else if (activeProvider != null &&
        activeProvider.baseUrl.trim().isNotEmpty) {
      try {
        summary = await ApiProviderClient.generateGroundedAnswer(
          config: activeProvider,
          question: cleanQuestion,
          hits: hits,
        );
        mode = '${activeProvider.mode}:${activeProvider.providerName}';
      } catch (e) {
        final top = hits.first;
        summary =
            'Provider "${activeProvider.providerName}" failed ($e). '
            'Fallback local match from "${top.documentTitle}" '
            '(chunk #${top.chunkIndex + 1}): ${_excerpt(top.content)}';
        mode = 'local_fallback';
      }
    } else {
      final top = hits.first;
      final sourceCount = hits.map((h) => h.documentId).toSet().length;
      summary =
          'Local semantic + keyword search found ${hits.length} matching '
          'chunk(s) across $sourceCount note(s). Top match from '
          '"${top.documentTitle}" (chunk #${top.chunkIndex + 1}): '
          '${_excerpt(top.content)}';
    }

    final now = DateTime.now().toUtc();
    await QuestionLog.db.insertRow(
      session,
      QuestionLog(
        ownerId: userId,
        question: cleanQuestion,
        answerSummary: summary,
        citedChunkIdsJson: jsonEncode(hits.map((h) => h.chunkId).toList()),
        createdAt: now,
      ),
    );

    return AskResult(
      question: cleanQuestion,
      answerSummary: summary,
      mode: mode,
      hits: hits,
      loggedAt: now,
    );
  }

  Future<List<QuestionLog>> history(
    Session session, {
    int limit = 20,
  }) async {
    final userId = requireAuthUserId(session);
    return QuestionLog.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.createdAt.desc()],
      limit: limit.clamp(1, 50),
    );
  }

  static String _excerpt(String text, {int maxLen = 220}) {
    final singleLine = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (singleLine.length <= maxLen) return singleLine;
    return '${singleLine.substring(0, maxLen).trimRight()}...';
  }
}
