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

abstract class ShareLink
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ShareLink._({
    this.id,
    required this.fileId,
    required this.ownerId,
    required this.tokenHash,
    required this.expiresAt,
    this.revokedAt,
    required this.createdAt,
  });

  factory ShareLink({
    int? id,
    required int fileId,
    required String ownerId,
    required String tokenHash,
    required DateTime expiresAt,
    DateTime? revokedAt,
    required DateTime createdAt,
  }) = _ShareLinkImpl;

  factory ShareLink.fromJson(Map<String, dynamic> jsonSerialization) {
    return ShareLink(
      id: jsonSerialization['id'] as int?,
      fileId: jsonSerialization['fileId'] as int,
      ownerId: jsonSerialization['ownerId'] as String,
      tokenHash: jsonSerialization['tokenHash'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      revokedAt: jsonSerialization['revokedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['revokedAt']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int fileId;

  String ownerId;

  String tokenHash;

  DateTime expiresAt;

  DateTime? revokedAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [ShareLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ShareLink copyWith({
    int? id,
    int? fileId,
    String? ownerId,
    String? tokenHash,
    DateTime? expiresAt,
    DateTime? revokedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ShareLink',
      if (id != null) 'id': id,
      'fileId': fileId,
      'ownerId': ownerId,
      'tokenHash': tokenHash,
      'expiresAt': expiresAt.toJson(),
      if (revokedAt != null) 'revokedAt': revokedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ShareLink',
      if (id != null) 'id': id,
      'fileId': fileId,
      'ownerId': ownerId,
      'tokenHash': tokenHash,
      'expiresAt': expiresAt.toJson(),
      if (revokedAt != null) 'revokedAt': revokedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ShareLinkImpl extends ShareLink {
  _ShareLinkImpl({
    int? id,
    required int fileId,
    required String ownerId,
    required String tokenHash,
    required DateTime expiresAt,
    DateTime? revokedAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         fileId: fileId,
         ownerId: ownerId,
         tokenHash: tokenHash,
         expiresAt: expiresAt,
         revokedAt: revokedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ShareLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ShareLink copyWith({
    Object? id = _Undefined,
    int? fileId,
    String? ownerId,
    String? tokenHash,
    DateTime? expiresAt,
    DateTime? revokedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return ShareLink(
      id: id is int? ? id : this.id,
      fileId: fileId ?? this.fileId,
      ownerId: ownerId ?? this.ownerId,
      tokenHash: tokenHash ?? this.tokenHash,
      expiresAt: expiresAt ?? this.expiresAt,
      revokedAt: revokedAt is _isc.UndefinedSentinel
          ? this.revokedAt
          : revokedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
