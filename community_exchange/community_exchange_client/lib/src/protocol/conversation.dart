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

abstract class Conversation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Conversation._({
    this.id,
    required this.communityId,
    required this.listingId,
    required this.initiatorId,
    required this.ownerId,
    required this.claimStatus,
    this.claimAnswer,
    this.blockedByUserId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Conversation({
    int? id,
    required int communityId,
    required int listingId,
    required String initiatorId,
    required String ownerId,
    required String claimStatus,
    String? claimAnswer,
    String? blockedByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ConversationImpl;

  factory Conversation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Conversation(
      id: jsonSerialization['id'] as int?,
      communityId: jsonSerialization['communityId'] as int,
      listingId: jsonSerialization['listingId'] as int,
      initiatorId: jsonSerialization['initiatorId'] as String,
      ownerId: jsonSerialization['ownerId'] as String,
      claimStatus: jsonSerialization['claimStatus'] as String,
      claimAnswer: jsonSerialization['claimAnswer'] as String?,
      blockedByUserId: jsonSerialization['blockedByUserId'] as String?,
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

  int listingId;

  String initiatorId;

  String ownerId;

  String claimStatus;

  String? claimAnswer;

  String? blockedByUserId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Conversation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Conversation copyWith({
    int? id,
    int? communityId,
    int? listingId,
    String? initiatorId,
    String? ownerId,
    String? claimStatus,
    String? claimAnswer,
    String? blockedByUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Conversation',
      if (id != null) 'id': id,
      'communityId': communityId,
      'listingId': listingId,
      'initiatorId': initiatorId,
      'ownerId': ownerId,
      'claimStatus': claimStatus,
      if (claimAnswer != null) 'claimAnswer': claimAnswer,
      if (blockedByUserId != null) 'blockedByUserId': blockedByUserId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Conversation',
      if (id != null) 'id': id,
      'communityId': communityId,
      'listingId': listingId,
      'initiatorId': initiatorId,
      'ownerId': ownerId,
      'claimStatus': claimStatus,
      if (claimAnswer != null) 'claimAnswer': claimAnswer,
      if (blockedByUserId != null) 'blockedByUserId': blockedByUserId,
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

class _ConversationImpl extends Conversation {
  _ConversationImpl({
    int? id,
    required int communityId,
    required int listingId,
    required String initiatorId,
    required String ownerId,
    required String claimStatus,
    String? claimAnswer,
    String? blockedByUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         communityId: communityId,
         listingId: listingId,
         initiatorId: initiatorId,
         ownerId: ownerId,
         claimStatus: claimStatus,
         claimAnswer: claimAnswer,
         blockedByUserId: blockedByUserId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Conversation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Conversation copyWith({
    Object? id = _Undefined,
    int? communityId,
    int? listingId,
    String? initiatorId,
    String? ownerId,
    String? claimStatus,
    Object? claimAnswer = _Undefined,
    Object? blockedByUserId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Conversation(
      id: id is int? ? id : this.id,
      communityId: communityId ?? this.communityId,
      listingId: listingId ?? this.listingId,
      initiatorId: initiatorId ?? this.initiatorId,
      ownerId: ownerId ?? this.ownerId,
      claimStatus: claimStatus ?? this.claimStatus,
      claimAnswer: claimAnswer is String? ? claimAnswer : this.claimAnswer,
      blockedByUserId: blockedByUserId is String?
          ? blockedByUserId
          : this.blockedByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
