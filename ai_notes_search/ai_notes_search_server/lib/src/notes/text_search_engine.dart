import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

/// Local, zero-cost text chunking, PDF text extraction, and deterministic
/// feature-hashed vector embedding + keyword scoring engine.
class TextSearchEngine {
  static const int embeddingDimensions = 128;

  static const Set<String> _stopWords = {
    'a',
    'an',
    'and',
    'are',
    'as',
    'at',
    'be',
    'by',
    'for',
    'from',
    'has',
    'he',
    'in',
    'is',
    'it',
    'its',
    'of',
    'on',
    'or',
    'that',
    'the',
    'to',
    'was',
    'were',
    'will',
    'with',
    'what',
    'when',
    'where',
    'who',
    'why',
    'how',
    'do',
    'does',
    'did',
    'can',
    'could',
    'should',
    'would',
    'this',
    'these',
    'those',
    'my',
    'your',
    'our',
    'their',
  };

  /// Splits [rawText] into overlapping chunks around [maxChars] characters.
  static List<String> chunkText(
    String rawText, {
    int maxChars = 420,
    int overlapChars = 60,
  }) {
    final normalized = rawText
        .replaceAll('\r\n', '\n')
        .replaceAll(RegExp(r'\n{3,}'), '\n\n')
        .trim();
    if (normalized.isEmpty) return const [];
    if (normalized.length <= maxChars) return [normalized];

    final chunks = <String>[];
    var start = 0;
    while (start < normalized.length) {
      var end = min(start + maxChars, normalized.length);
      if (end < normalized.length) {
        final paragraphBreak = normalized.lastIndexOf('\n\n', end);
        final sentenceBreak = normalized.lastIndexOf('. ', end);
        final spaceBreak = normalized.lastIndexOf(' ', end);
        if (paragraphBreak > start + maxChars ~/ 2) {
          end = paragraphBreak;
        } else if (sentenceBreak > start + maxChars ~/ 2) {
          end = sentenceBreak + 1;
        } else if (spaceBreak > start + maxChars ~/ 3) {
          end = spaceBreak;
        }
      }

      final slice = normalized.substring(start, end).trim();
      if (slice.isNotEmpty) {
        chunks.add(slice);
      }
      if (end >= normalized.length) break;
      start = max(end - overlapChars, start + 1);
    }
    return chunks;
  }

  /// Extracts readable text literals from simple uncompressed PDF streams.
  static String extractTextFromPdfBytes(Uint8List bytes) {
    final raw = latin1.decode(bytes, allowInvalid: true);
    final matches = RegExp(r'\(([^()\\]{2,})\)').allMatches(raw);
    final buffer = StringBuffer();
    for (final m in matches) {
      final segment = m.group(1)?.trim() ?? '';
      if (segment.isEmpty) continue;
      if (RegExp(r'[A-Za-z0-9]{2,}').hasMatch(segment)) {
        buffer.write(segment);
        buffer.write(' ');
      }
    }
    final extracted = buffer.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
    if (extracted.isEmpty) {
      throw ArgumentError(
        'Could not extract plain text from this PDF locally. '
        'Please paste the note text or upload a .txt/.md file.',
      );
    }
    return extracted;
  }

  /// Extracts normalized non-stopword tokens from [text].
  static List<String> tokenize(String text) {
    final matches = RegExp(r'[a-z0-9]+').allMatches(text.toLowerCase());
    final tokens = <String>[];
    for (final m in matches) {
      final token = m.group(0)!;
      if (token.length < 2 || _stopWords.contains(token)) continue;
      tokens.add(token);
    }
    return tokens;
  }

  /// Computes a deterministic L2-normalized local embedding vector using
  /// signed feature hashing over tokens and character trigrams.
  static List<double> computeEmbedding(String text) {
    final vec = List<double>.filled(embeddingDimensions, 0.0);
    final tokens = tokenize(text);
    if (tokens.isEmpty) return vec;

    for (final token in tokens) {
      _addFeature(vec, 'w:$token', 1.5);
      if (token.length >= 3) {
        for (var i = 0; i <= token.length - 3; i++) {
          _addFeature(vec, 'g:${token.substring(i, i + 3)}', 0.45);
        }
      }
    }

    var normSq = 0.0;
    for (final v in vec) {
      normSq += v * v;
    }
    if (normSq <= 0) return vec;
    final norm = sqrt(normSq);
    for (var i = 0; i < vec.length; i++) {
      vec[i] = vec[i] / norm;
    }
    return vec;
  }

  static void _addFeature(List<double> vec, String feature, double weight) {
    var hash = 2166136261;
    for (final code in feature.codeUnits) {
      hash ^= code;
      hash = (hash * 16777619) & 0x7fffffff;
    }
    final bucket = hash % embeddingDimensions;
    final sign = (hash & 1) == 0 ? 1.0 : -1.0;
    vec[bucket] += sign * weight;
  }

  static List<double> decodeEmbedding(String embeddingJson) {
    final decoded = jsonDecode(embeddingJson) as List<dynamic>;
    return decoded.map((e) => (e as num).toDouble()).toList();
  }

  static double cosineSimilarity(List<double> a, List<double> b) {
    final len = min(a.length, b.length);
    var dot = 0.0;
    for (var i = 0; i < len; i++) {
      dot += a[i] * b[i];
    }
    return dot < 0 ? 0.0 : dot;
  }

  /// Combines vector cosine similarity with exact keyword overlap.
  static ({double score, List<String> matchedTerms}) scoreChunk({
    required List<String> queryTokens,
    required List<double> queryEmbedding,
    required String chunkContent,
    required List<double> chunkEmbedding,
  }) {
    if (queryTokens.isEmpty) {
      return (score: 0.0, matchedTerms: const []);
    }
    final chunkLower = chunkContent.toLowerCase();
    final chunkTokens = tokenize(chunkContent).toSet();
    final matched = <String>[];
    for (final qt in queryTokens.toSet()) {
      if (chunkTokens.contains(qt) || chunkLower.contains(qt)) {
        matched.add(qt);
      }
    }

    final keywordRatio = matched.length / queryTokens.toSet().length;
    final cosine = cosineSimilarity(queryEmbedding, chunkEmbedding);
    final combined = (0.60 * cosine) + (0.40 * keywordRatio);
    return (score: combined, matchedTerms: matched);
  }
}
