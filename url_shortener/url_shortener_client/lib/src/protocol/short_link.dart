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

abstract class ShortLink
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ShortLink._({
    this.id,
    required this.slug,
    required this.targetUrl,
    required this.ownerId,
    required this.isActive,
    required this.createdAt,
  });

  factory ShortLink({
    int? id,
    required String slug,
    required String targetUrl,
    required String ownerId,
    required bool isActive,
    required DateTime createdAt,
  }) = _ShortLinkImpl;

  factory ShortLink.fromJson(Map<String, dynamic> jsonSerialization) {
    return ShortLink(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      targetUrl: jsonSerialization['targetUrl'] as String,
      ownerId: jsonSerialization['ownerId'] as String,
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String targetUrl;

  String ownerId;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [ShortLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ShortLink copyWith({
    int? id,
    String? slug,
    String? targetUrl,
    String? ownerId,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ShortLink',
      if (id != null) 'id': id,
      'slug': slug,
      'targetUrl': targetUrl,
      'ownerId': ownerId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ShortLink',
      if (id != null) 'id': id,
      'slug': slug,
      'targetUrl': targetUrl,
      'ownerId': ownerId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ShortLinkImpl extends ShortLink {
  _ShortLinkImpl({
    int? id,
    required String slug,
    required String targetUrl,
    required String ownerId,
    required bool isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         slug: slug,
         targetUrl: targetUrl,
         ownerId: ownerId,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ShortLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ShortLink copyWith({
    Object? id = _Undefined,
    String? slug,
    String? targetUrl,
    String? ownerId,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return ShortLink(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      targetUrl: targetUrl ?? this.targetUrl,
      ownerId: ownerId ?? this.ownerId,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
