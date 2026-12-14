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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class NoteChunk
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NoteChunk._({
    this.id,
    required this.documentId,
    required this.ownerId,
    required this.chunkIndex,
    required this.content,
    required this.embeddingJson,
    required this.tokenCount,
  });

  factory NoteChunk({
    int? id,
    required int documentId,
    required _isc.UuidValue ownerId,
    required int chunkIndex,
    required String content,
    required String embeddingJson,
    required int tokenCount,
  }) = _NoteChunkImpl;

  factory NoteChunk.fromJson(Map<String, dynamic> jsonSerialization) {
    return NoteChunk(
      id: jsonSerialization['id'] as int?,
      documentId: jsonSerialization['documentId'] as int,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      content: jsonSerialization['content'] as String,
      embeddingJson: jsonSerialization['embeddingJson'] as String,
      tokenCount: jsonSerialization['tokenCount'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int documentId;

  _isc.UuidValue ownerId;

  int chunkIndex;

  String content;

  String embeddingJson;

  int tokenCount;

  /// Returns a shallow copy of this [NoteChunk]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NoteChunk copyWith({
    int? id,
    int? documentId,
    _isc.UuidValue? ownerId,
    int? chunkIndex,
    String? content,
    String? embeddingJson,
    int? tokenCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NoteChunk',
      if (id != null) 'id': id,
      'documentId': documentId,
      'ownerId': ownerId.toJson(),
      'chunkIndex': chunkIndex,
      'content': content,
      'embeddingJson': embeddingJson,
      'tokenCount': tokenCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NoteChunk',
      if (id != null) 'id': id,
      'documentId': documentId,
      'ownerId': ownerId.toJson(),
      'chunkIndex': chunkIndex,
      'content': content,
      'embeddingJson': embeddingJson,
      'tokenCount': tokenCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NoteChunkImpl extends NoteChunk {
  _NoteChunkImpl({
    int? id,
    required int documentId,
    required _isc.UuidValue ownerId,
    required int chunkIndex,
    required String content,
    required String embeddingJson,
    required int tokenCount,
  }) : super._(
         id: id,
         documentId: documentId,
         ownerId: ownerId,
         chunkIndex: chunkIndex,
         content: content,
         embeddingJson: embeddingJson,
         tokenCount: tokenCount,
       );

  /// Returns a shallow copy of this [NoteChunk]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NoteChunk copyWith({
    Object? id = _Undefined,
    int? documentId,
    _isc.UuidValue? ownerId,
    int? chunkIndex,
    String? content,
    String? embeddingJson,
    int? tokenCount,
  }) {
    return NoteChunk(
      id: id is int? ? id : this.id,
      documentId: documentId ?? this.documentId,
      ownerId: ownerId ?? this.ownerId,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      content: content ?? this.content,
      embeddingJson: embeddingJson ?? this.embeddingJson,
      tokenCount: tokenCount ?? this.tokenCount,
    );
  }
}
