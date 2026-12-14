/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:ai_notes_search_client/src/protocol/protocol.dart' as _iizjbp8d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class SearchHit
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SearchHit._({
    required this.documentId,
    required this.documentTitle,
    required this.chunkId,
    required this.chunkIndex,
    required this.content,
    required this.score,
    required this.matchedTerms,
  });

  factory SearchHit({
    required int documentId,
    required String documentTitle,
    required int chunkId,
    required int chunkIndex,
    required String content,
    required double score,
    required List<String> matchedTerms,
  }) = _SearchHitImpl;

  factory SearchHit.fromJson(Map<String, dynamic> jsonSerialization) {
    return SearchHit(
      documentId: jsonSerialization['documentId'] as int,
      documentTitle: jsonSerialization['documentTitle'] as String,
      chunkId: jsonSerialization['chunkId'] as int,
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      content: jsonSerialization['content'] as String,
      score: (jsonSerialization['score'] as num).toDouble(),
      matchedTerms: _iizjbp8d.Protocol().deserialize<List<String>>(
        jsonSerialization['matchedTerms'],
      ),
    );
  }

  int documentId;

  String documentTitle;

  int chunkId;

  int chunkIndex;

  String content;

  double score;

  List<String> matchedTerms;

  /// Returns a shallow copy of this [SearchHit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SearchHit copyWith({
    int? documentId,
    String? documentTitle,
    int? chunkId,
    int? chunkIndex,
    String? content,
    double? score,
    List<String>? matchedTerms,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SearchHit',
      'documentId': documentId,
      'documentTitle': documentTitle,
      'chunkId': chunkId,
      'chunkIndex': chunkIndex,
      'content': content,
      'score': score,
      'matchedTerms': matchedTerms.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SearchHit',
      'documentId': documentId,
      'documentTitle': documentTitle,
      'chunkId': chunkId,
      'chunkIndex': chunkIndex,
      'content': content,
      'score': score,
      'matchedTerms': matchedTerms.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SearchHitImpl extends SearchHit {
  _SearchHitImpl({
    required int documentId,
    required String documentTitle,
    required int chunkId,
    required int chunkIndex,
    required String content,
    required double score,
    required List<String> matchedTerms,
  }) : super._(
         documentId: documentId,
         documentTitle: documentTitle,
         chunkId: chunkId,
         chunkIndex: chunkIndex,
         content: content,
         score: score,
         matchedTerms: matchedTerms,
       );

  /// Returns a shallow copy of this [SearchHit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SearchHit copyWith({
    int? documentId,
    String? documentTitle,
    int? chunkId,
    int? chunkIndex,
    String? content,
    double? score,
    List<String>? matchedTerms,
  }) {
    return SearchHit(
      documentId: documentId ?? this.documentId,
      documentTitle: documentTitle ?? this.documentTitle,
      chunkId: chunkId ?? this.chunkId,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      content: content ?? this.content,
      score: score ?? this.score,
      matchedTerms: matchedTerms ?? this.matchedTerms.map((e0) => e0).toList(),
    );
  }
}
