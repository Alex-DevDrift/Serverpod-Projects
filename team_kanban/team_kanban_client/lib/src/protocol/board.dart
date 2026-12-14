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

abstract class Board
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Board._({
    this.id,
    required this.name,
    required this.description,
    required this.inviteCode,
    required this.ownerId,
    required this.createdAt,
  });

  factory Board({
    int? id,
    required String name,
    required String description,
    required String inviteCode,
    required String ownerId,
    required DateTime createdAt,
  }) = _BoardImpl;

  factory Board.fromJson(Map<String, dynamic> jsonSerialization) {
    return Board(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      inviteCode: jsonSerialization['inviteCode'] as String,
      ownerId: jsonSerialization['ownerId'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String description;

  String inviteCode;

  String ownerId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Board]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Board copyWith({
    int? id,
    String? name,
    String? description,
    String? inviteCode,
    String? ownerId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Board',
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      'inviteCode': inviteCode,
      'ownerId': ownerId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Board',
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      'inviteCode': inviteCode,
      'ownerId': ownerId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BoardImpl extends Board {
  _BoardImpl({
    int? id,
    required String name,
    required String description,
    required String inviteCode,
    required String ownerId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         description: description,
         inviteCode: inviteCode,
         ownerId: ownerId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Board]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Board copyWith({
    Object? id = _Undefined,
    String? name,
    String? description,
    String? inviteCode,
    String? ownerId,
    DateTime? createdAt,
  }) {
    return Board(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      inviteCode: inviteCode ?? this.inviteCode,
      ownerId: ownerId ?? this.ownerId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
