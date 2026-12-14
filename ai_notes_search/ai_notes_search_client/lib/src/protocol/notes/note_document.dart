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

abstract class NoteDocument
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NoteDocument._({
    this.id,
    required this.ownerId,
    required this.title,
    required this.sourceType,
    required this.rawText,
    required this.chunkCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NoteDocument({
    int? id,
    required _isc.UuidValue ownerId,
    required String title,
    required String sourceType,
    required String rawText,
    required int chunkCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _NoteDocumentImpl;

  factory NoteDocument.fromJson(Map<String, dynamic> jsonSerialization) {
    return NoteDocument(
      id: jsonSerialization['id'] as int?,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      title: jsonSerialization['title'] as String,
      sourceType: jsonSerialization['sourceType'] as String,
      rawText: jsonSerialization['rawText'] as String,
      chunkCount: jsonSerialization['chunkCount'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue ownerId;

  String title;

  String sourceType;

  String rawText;

  int chunkCount;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [NoteDocument]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NoteDocument copyWith({
    int? id,
    _isc.UuidValue? ownerId,
    String? title,
    String? sourceType,
    String? rawText,
    int? chunkCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NoteDocument',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'title': title,
      'sourceType': sourceType,
      'rawText': rawText,
      'chunkCount': chunkCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NoteDocument',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'title': title,
      'sourceType': sourceType,
      'rawText': rawText,
      'chunkCount': chunkCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NoteDocumentImpl extends NoteDocument {
  _NoteDocumentImpl({
    int? id,
    required _isc.UuidValue ownerId,
    required String title,
    required String sourceType,
    required String rawText,
    required int chunkCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         title: title,
         sourceType: sourceType,
         rawText: rawText,
         chunkCount: chunkCount,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [NoteDocument]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NoteDocument copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerId,
    String? title,
    String? sourceType,
    String? rawText,
    int? chunkCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NoteDocument(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      sourceType: sourceType ?? this.sourceType,
      rawText: rawText ?? this.rawText,
      chunkCount: chunkCount ?? this.chunkCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
