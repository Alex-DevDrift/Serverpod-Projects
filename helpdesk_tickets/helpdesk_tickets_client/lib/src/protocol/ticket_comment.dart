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

abstract class TicketComment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TicketComment._({
    this.id,
    required this.ticketId,
    required this.authorId,
    required this.body,
    required this.isInternal,
    required this.createdAt,
  });

  factory TicketComment({
    int? id,
    required int ticketId,
    required String authorId,
    required String body,
    required bool isInternal,
    required DateTime createdAt,
  }) = _TicketCommentImpl;

  factory TicketComment.fromJson(Map<String, dynamic> jsonSerialization) {
    return TicketComment(
      id: jsonSerialization['id'] as int?,
      ticketId: jsonSerialization['ticketId'] as int,
      authorId: jsonSerialization['authorId'] as String,
      body: jsonSerialization['body'] as String,
      isInternal: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isInternal'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int ticketId;

  String authorId;

  String body;

  bool isInternal;

  DateTime createdAt;

  /// Returns a shallow copy of this [TicketComment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TicketComment copyWith({
    int? id,
    int? ticketId,
    String? authorId,
    String? body,
    bool? isInternal,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TicketComment',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      'authorId': authorId,
      'body': body,
      'isInternal': isInternal,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TicketComment',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      'authorId': authorId,
      'body': body,
      'isInternal': isInternal,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TicketCommentImpl extends TicketComment {
  _TicketCommentImpl({
    int? id,
    required int ticketId,
    required String authorId,
    required String body,
    required bool isInternal,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ticketId: ticketId,
         authorId: authorId,
         body: body,
         isInternal: isInternal,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TicketComment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TicketComment copyWith({
    Object? id = _Undefined,
    int? ticketId,
    String? authorId,
    String? body,
    bool? isInternal,
    DateTime? createdAt,
  }) {
    return TicketComment(
      id: id is int? ? id : this.id,
      ticketId: ticketId ?? this.ticketId,
      authorId: authorId ?? this.authorId,
      body: body ?? this.body,
      isInternal: isInternal ?? this.isInternal,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
