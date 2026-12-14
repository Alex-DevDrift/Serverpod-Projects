import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given AI Notes Search endpoints', (sessionBuilder, endpoints) {
    final userAId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final userBId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final userASession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userAId.toString(),
        <Scope>{},
      ),
    );
    final userBSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userBId.toString(),
        <Scope>{},
      ),
    );

    test('answers cite own notes and isolate other users', () async {
      final doc = await endpoints.document.uploadNote(
        userASession,
        title: 'Postgres Indexing Notes',
        rawText:
            'B-tree indexes speed up equality and range queries on ordered columns. '
            'Always measure query plans with EXPLAIN ANALYZE before adding extra indexes.',
        sourceType: 'text',
      );
      expect(doc.id, isNotNull);
      expect(doc.chunkCount, greaterThan(0));

      final askResult = await endpoints.search.ask(
        userASession,
        'How do B-tree indexes help query plans?',
      );
      expect(askResult.mode, 'local_semantic_search');
      expect(askResult.hits, isNotEmpty);
      expect(askResult.hits.first.documentTitle, 'Postgres Indexing Notes');
      expect(askResult.hits.first.matchedTerms, contains('indexes'));

      final history = await endpoints.search.history(userASession, limit: 20);
      expect(history, isNotEmpty);
      expect(history.first.question, 'How do B-tree indexes help query plans?');

      // User B cannot see or search User A's notes.
      final userBNotes = await endpoints.document.listNotes(userBSession);
      expect(userBNotes, isEmpty);

      final userBHits = await endpoints.search.search(
        userBSession,
        'B-tree indexes EXPLAIN ANALYZE',
        limit: 8,
      );
      expect(userBHits, isEmpty);

      await expectLater(
        endpoints.document.getNote(userBSession, doc.id!),
        throwsException,
      );
      await expectLater(
        endpoints.document.deleteNote(userBSession, doc.id!),
        throwsException,
      );
    });

    test('deleted note no longer appears in search or ask results', () async {
      final doc = await endpoints.document.uploadNote(
        userASession,
        title: 'Temporary Study Guide',
        rawText:
            'Photosynthesis converts light energy into chemical energy inside chloroplasts.',
        sourceType: 'text',
      );

      final beforeDelete = await endpoints.search.search(
        userASession,
        'chloroplasts photosynthesis',
        limit: 8,
      );
      expect(beforeDelete, isNotEmpty);

      final deleted = await endpoints.document.deleteNote(userASession, doc.id!);
      expect(deleted, isTrue);

      final afterDelete = await endpoints.search.search(
        userASession,
        'chloroplasts photosynthesis',
        limit: 8,
      );
      expect(afterDelete, isEmpty);
    });

    test('pdf upload extracts readable text streams locally', () async {
      const fakePdf =
          '%PDF-1.4\n1 0 obj\n<<>>\nstream\nBT (Serverpod uses YAML models for type safe ORM) Tj ET\nendstream\nendobj\n%%EOF';
      final bytes = Uint8List.fromList(latin1.encode(fakePdf));
      final byteData = ByteData.sublistView(bytes);

      final doc = await endpoints.document.uploadPdfNote(
        userASession,
        title: 'Serverpod PDF Summary',
        pdfBytes: byteData,
      );
      expect(doc.sourceType, 'pdf');
      expect(doc.rawText, contains('YAML models'));

      final hits = await endpoints.search.search(
        userASession,
        'YAML models',
        limit: 8,
      );
      expect(hits, isNotEmpty);
      expect(hits.first.documentId, doc.id);
    });

    test(
      'provider config masks keys, isolates users, and calls local/external API',
      () async {
        // Spin up a local mock HTTP server simulating an OpenAI-compatible API.
        String? receivedAuth;
        String? receivedBody;
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        server.listen((request) async {
          receivedAuth = request.headers.value(HttpHeaders.authorizationHeader);
          receivedBody = await utf8.decodeStream(request);
          request.response.statusCode = 200;
          request.response.headers.contentType = ContentType.json;
          request.response.write(
            jsonEncode({
              'choices': [
                {
                  'message': {
                    'content':
                        'From Postgres Indexing Notes: B-tree indexes speed up range queries.',
                  },
                },
              ],
            }),
          );
          await request.response.close();
        });

        try {
          await endpoints.document.uploadNote(
            userASession,
            title: 'Postgres Indexing Notes',
            rawText:
                'B-tree indexes speed up equality and range queries on ordered columns.',
            sourceType: 'text',
          );

          final saved = await endpoints.provider.saveProvider(
            userASession,
            providerName: 'custom-openai',
            mode: 'local',
            baseUrl: 'http://127.0.0.1:${server.port}',
            modelName: 'local-test-model',
            apiKey: 'sk-test-secret-9876',
            activate: true,
          );
          expect(saved.hasApiKey, isTrue);
          expect(saved.maskedApiKey, 'sk-...9876');

          // User B cannot see or delete User A's provider config.
          final userBProviders = await endpoints.provider.listProviders(
            userBSession,
          );
          expect(userBProviders, isEmpty);
          await expectLater(
            endpoints.provider.deleteProvider(userBSession, saved.id!),
            throwsException,
          );

          // External mode rejects non-https URL or empty API key.
          await expectLater(
            endpoints.provider.saveProvider(
              userASession,
              providerName: 'openai',
              mode: 'external',
              baseUrl: 'http://insecure.example.com',
              modelName: 'gpt-4o-mini',
              apiKey: 'sk-1234567',
              activate: false,
            ),
            throwsArgumentError,
          );

          final askResult = await endpoints.search.ask(
            userASession,
            'How do B-tree indexes help?',
          );
          expect(askResult.mode, 'local:custom-openai');
          expect(
            askResult.answerSummary,
            contains('B-tree indexes speed up range queries'),
          );
          expect(receivedAuth, 'Bearer sk-test-secret-9876');
          expect(receivedBody, contains('local-test-model'));
          expect(receivedBody, contains('Postgres Indexing Notes'));
        } finally {
          await server.close(force: true);
        }
      },
    );
  });
}
