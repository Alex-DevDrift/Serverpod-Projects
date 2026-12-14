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

abstract class CardComment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CardComment._({
    this.id,
    required this.cardId,
    required this.authorId,
    required this.body,
    required this.createdAt,
  });

  factory CardComment({
    int? id,
    required int cardId,
    required String authorId,
    required String body,
    required DateTime createdAt,
  }) = _CardCommentImpl;

  factory CardComment.fromJson(Map<String, dynamic> jsonSerialization) {
    return CardComment(
      id: jsonSerialization['id'] as int?,
      cardId: jsonSerialization['cardId'] as int,
      authorId: jsonSerialization['authorId'] as String,
      body: jsonSerialization['body'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int cardId;

  String authorId;

  String body;

  DateTime createdAt;

  /// Returns a shallow copy of this [CardComment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CardComment copyWith({
    int? id,
    int? cardId,
    String? authorId,
    String? body,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CardComment',
      if (id != null) 'id': id,
      'cardId': cardId,
      'authorId': authorId,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CardComment',
      if (id != null) 'id': id,
      'cardId': cardId,
      'authorId': authorId,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CardCommentImpl extends CardComment {
  _CardCommentImpl({
    int? id,
    required int cardId,
    required String authorId,
    required String body,
    required DateTime createdAt,
  }) : super._(
         id: id,
         cardId: cardId,
         authorId: authorId,
         body: body,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CardComment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CardComment copyWith({
    Object? id = _Undefined,
    int? cardId,
    String? authorId,
    String? body,
    DateTime? createdAt,
  }) {
    return CardComment(
      id: id is int? ? id : this.id,
      cardId: cardId ?? this.cardId,
      authorId: authorId ?? this.authorId,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
