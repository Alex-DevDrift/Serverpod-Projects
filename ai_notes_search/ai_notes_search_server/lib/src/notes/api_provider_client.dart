import 'dart:convert';
import 'dart:io';

import '../generated/protocol.dart';

/// Unified HTTP caller for local (e.g. Ollama / local OpenAI-compatible) and
/// external (OpenAI-compatible / Gemini) providers using user-configured
/// provider name and API key.
class ApiProviderClient {
  static Future<String> generateGroundedAnswer({
    required ApiProviderConfig config,
    required String question,
    required List<SearchHit> hits,
    Duration timeout = const Duration(seconds: 20),
  }) async {
    final contextText = hits
        .map(
          (h) =>
              '[Source: ${h.documentTitle} #${h.chunkIndex + 1}]\n${h.content}',
        )
        .join('\n\n');

    final prompt =
        'Answer the user question using ONLY the provided note excerpts. '
        'Cite the source note title.\n\n'
        'Question: $question\n\n'
        'Excerpts:\n$contextText';

    final provider = config.providerName.trim().toLowerCase();
    final base = config.baseUrl.trim().replaceAll(RegExp(r'/+$'), '');
    if (base.isEmpty) {
      throw ArgumentError('Base URL is required for provider "$provider".');
    }

    final client = HttpClient()
      ..connectionTimeout = timeout
      ..findProxy = (uri) {
        if (uri.host == '127.0.0.1' ||
            uri.host == 'localhost' ||
            uri.host == '::1') {
          return 'DIRECT';
        }
        return HttpClient.findProxyFromEnvironment(uri);
      };
    try {
      if (provider == 'gemini') {
        final model = config.modelName.trim().isEmpty
            ? 'gemini-2.0-flash'
            : config.modelName.trim();
        final uri = Uri.parse(
          '$base/models/$model:generateContent',
        );
        final req = await client.postUrl(uri).timeout(timeout);
        req.headers.contentType = ContentType.json;
        if (config.apiKey.trim().isNotEmpty) {
          req.headers.set('x-goog-api-key', config.apiKey.trim());
        }
        req.write(
          jsonEncode({
            'contents': [
              {
                'parts': [
                  {'text': prompt},
                ],
              },
            ],
          }),
        );
        final res = await req.close().timeout(timeout);
        final body = await utf8.decodeStream(res).timeout(timeout);
        if (res.statusCode < 200 || res.statusCode >= 300) {
          throw HttpException('Provider HTTP ${res.statusCode}: $body');
        }
        final json = jsonDecode(body) as Map<String, dynamic>;
        final candidates = json['candidates'] as List<dynamic>?;
        final text =
            candidates?.firstOrNull?['content']?['parts']?.firstOrNull?['text']
                as String?;
        if (text == null || text.trim().isEmpty) {
          throw const FormatException('Empty response from Gemini provider.');
        }
        return text.trim();
      }

      if (provider == 'ollama') {
        final uri = Uri.parse(
          base.endsWith('/api/chat') ? base : '$base/api/chat',
        );
        final req = await client.postUrl(uri).timeout(timeout);
        req.headers.contentType = ContentType.json;
        if (config.apiKey.trim().isNotEmpty) {
          req.headers.set(
            HttpHeaders.authorizationHeader,
            'Bearer ${config.apiKey.trim()}',
          );
        }
        req.write(
          jsonEncode({
            'model': config.modelName.trim().isEmpty
                ? 'llama3.2'
                : config.modelName.trim(),
            'stream': false,
            'messages': [
              {'role': 'user', 'content': prompt},
            ],
          }),
        );
        final res = await req.close().timeout(timeout);
        final body = await utf8.decodeStream(res).timeout(timeout);
        if (res.statusCode < 200 || res.statusCode >= 300) {
          throw HttpException('Provider HTTP ${res.statusCode}: $body');
        }
        final json = jsonDecode(body) as Map<String, dynamic>;
        final text = json['message']?['content'] as String?;
        if (text == null || text.trim().isEmpty) {
          throw const FormatException('Empty response from Ollama provider.');
        }
        return text.trim();
      }

      // Default: OpenAI-compatible /chat/completions (works for OpenAI, Groq,
      // OpenRouter, LM Studio, vLLM, or custom local/external endpoints).
      final uri = Uri.parse(
        base.endsWith('/chat/completions') ? base : '$base/chat/completions',
      );
      final req = await client.postUrl(uri).timeout(timeout);
      req.headers.contentType = ContentType.json;
      if (config.apiKey.trim().isNotEmpty) {
        req.headers.set(
          HttpHeaders.authorizationHeader,
          'Bearer ${config.apiKey.trim()}',
        );
      }
      req.write(
        jsonEncode({
          'model': config.modelName.trim().isEmpty
              ? 'gpt-4o-mini'
              : config.modelName.trim(),
          'messages': [
            {'role': 'user', 'content': prompt},
          ],
        }),
      );
      final res = await req.close().timeout(timeout);
      final body = await utf8.decodeStream(res).timeout(timeout);
      if (res.statusCode < 200 || res.statusCode >= 300) {
        throw HttpException('Provider HTTP ${res.statusCode}: $body');
      }
      final json = jsonDecode(body) as Map<String, dynamic>;
      final choices = json['choices'] as List<dynamic>?;
      final text = choices?.firstOrNull?['message']?['content'] as String?;
      if (text == null || text.trim().isEmpty) {
        throw const FormatException('Empty response from provider.');
      }
      return text.trim();
    } finally {
      client.close(force: true);
    }
  }
}
