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

abstract class Listing
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Listing._({
    this.id,
    required this.communityId,
    required this.ownerId,
    required this.type,
    required this.category,
    required this.title,
    required this.description,
    this.price,
    required this.zone,
    required this.zoneNote,
    required this.status,
    this.verificationQuestion,
    required this.expiresAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Listing({
    int? id,
    required int communityId,
    required String ownerId,
    required String type,
    required String category,
    required String title,
    required String description,
    int? price,
    required String zone,
    required String zoneNote,
    required String status,
    String? verificationQuestion,
    required DateTime expiresAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ListingImpl;

  factory Listing.fromJson(Map<String, dynamic> jsonSerialization) {
    return Listing(
      id: jsonSerialization['id'] as int?,
      communityId: jsonSerialization['communityId'] as int,
      ownerId: jsonSerialization['ownerId'] as String,
      type: jsonSerialization['type'] as String,
      category: jsonSerialization['category'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      price: jsonSerialization['price'] as int?,
      zone: jsonSerialization['zone'] as String,
      zoneNote: jsonSerialization['zoneNote'] as String,
      status: jsonSerialization['status'] as String,
      verificationQuestion:
          jsonSerialization['verificationQuestion'] as String?,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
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

  int communityId;

  String ownerId;

  String type;

  String category;

  String title;

  String description;

  int? price;

  String zone;

  String zoneNote;

  String status;

  String? verificationQuestion;

  DateTime expiresAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Listing copyWith({
    int? id,
    int? communityId,
    String? ownerId,
    String? type,
    String? category,
    String? title,
    String? description,
    int? price,
    String? zone,
    String? zoneNote,
    String? status,
    String? verificationQuestion,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Listing',
      if (id != null) 'id': id,
      'communityId': communityId,
      'ownerId': ownerId,
      'type': type,
      'category': category,
      'title': title,
      'description': description,
      if (price != null) 'price': price,
      'zone': zone,
      'zoneNote': zoneNote,
      'status': status,
      if (verificationQuestion != null)
        'verificationQuestion': verificationQuestion,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Listing',
      if (id != null) 'id': id,
      'communityId': communityId,
      'ownerId': ownerId,
      'type': type,
      'category': category,
      'title': title,
      'description': description,
      if (price != null) 'price': price,
      'zone': zone,
      'zoneNote': zoneNote,
      'status': status,
      if (verificationQuestion != null)
        'verificationQuestion': verificationQuestion,
      'expiresAt': expiresAt.toJson(),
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

class _ListingImpl extends Listing {
  _ListingImpl({
    int? id,
    required int communityId,
    required String ownerId,
    required String type,
    required String category,
    required String title,
    required String description,
    int? price,
    required String zone,
    required String zoneNote,
    required String status,
    String? verificationQuestion,
    required DateTime expiresAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         communityId: communityId,
         ownerId: ownerId,
         type: type,
         category: category,
         title: title,
         description: description,
         price: price,
         zone: zone,
         zoneNote: zoneNote,
         status: status,
         verificationQuestion: verificationQuestion,
         expiresAt: expiresAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Listing copyWith({
    Object? id = _Undefined,
    int? communityId,
    String? ownerId,
    String? type,
    String? category,
    String? title,
    String? description,
    Object? price = _Undefined,
    String? zone,
    String? zoneNote,
    String? status,
    Object? verificationQuestion = _Undefined,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Listing(
      id: id is int? ? id : this.id,
      communityId: communityId ?? this.communityId,
      ownerId: ownerId ?? this.ownerId,
      type: type ?? this.type,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price is int? ? price : this.price,
      zone: zone ?? this.zone,
      zoneNote: zoneNote ?? this.zoneNote,
      status: status ?? this.status,
      verificationQuestion: verificationQuestion is String?
          ? verificationQuestion
          : this.verificationQuestion,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
