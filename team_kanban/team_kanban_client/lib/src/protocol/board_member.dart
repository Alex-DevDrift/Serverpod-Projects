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

abstract class BoardMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BoardMember._({
    this.id,
    required this.boardId,
    required this.userId,
    required this.role,
    required this.joinedAt,
  });

  factory BoardMember({
    int? id,
    required int boardId,
    required String userId,
    required String role,
    required DateTime joinedAt,
  }) = _BoardMemberImpl;

  factory BoardMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return BoardMember(
      id: jsonSerialization['id'] as int?,
      boardId: jsonSerialization['boardId'] as int,
      userId: jsonSerialization['userId'] as String,
      role: jsonSerialization['role'] as String,
      joinedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int boardId;

  String userId;

  String role;

  DateTime joinedAt;

  /// Returns a shallow copy of this [BoardMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BoardMember copyWith({
    int? id,
    int? boardId,
    String? userId,
    String? role,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BoardMember',
      if (id != null) 'id': id,
      'boardId': boardId,
      'userId': userId,
      'role': role,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BoardMember',
      if (id != null) 'id': id,
      'boardId': boardId,
      'userId': userId,
      'role': role,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BoardMemberImpl extends BoardMember {
  _BoardMemberImpl({
    int? id,
    required int boardId,
    required String userId,
    required String role,
    required DateTime joinedAt,
  }) : super._(
         id: id,
         boardId: boardId,
         userId: userId,
         role: role,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [BoardMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BoardMember copyWith({
    Object? id = _Undefined,
    int? boardId,
    String? userId,
    String? role,
    DateTime? joinedAt,
  }) {
    return BoardMember(
      id: id is int? ? id : this.id,
      boardId: boardId ?? this.boardId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
