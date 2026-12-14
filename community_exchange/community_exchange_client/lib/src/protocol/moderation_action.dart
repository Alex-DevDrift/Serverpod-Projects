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

abstract class ModerationAction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationAction._({
    this.id,
    required this.communityId,
    required this.moderatorId,
    required this.action,
    required this.targetId,
    required this.reason,
    required this.createdAt,
  });

  factory ModerationAction({
    int? id,
    required int communityId,
    required String moderatorId,
    required String action,
    required String targetId,
    required String reason,
    required DateTime createdAt,
  }) = _ModerationActionImpl;

  factory ModerationAction.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationAction(
      id: jsonSerialization['id'] as int?,
      communityId: jsonSerialization['communityId'] as int,
      moderatorId: jsonSerialization['moderatorId'] as String,
      action: jsonSerialization['action'] as String,
      targetId: jsonSerialization['targetId'] as String,
      reason: jsonSerialization['reason'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int communityId;

  String moderatorId;

  String action;

  String targetId;

  String reason;

  DateTime createdAt;

  /// Returns a shallow copy of this [ModerationAction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationAction copyWith({
    int? id,
    int? communityId,
    String? moderatorId,
    String? action,
    String? targetId,
    String? reason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationAction',
      if (id != null) 'id': id,
      'communityId': communityId,
      'moderatorId': moderatorId,
      'action': action,
      'targetId': targetId,
      'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationAction',
      if (id != null) 'id': id,
      'communityId': communityId,
      'moderatorId': moderatorId,
      'action': action,
      'targetId': targetId,
      'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModerationActionImpl extends ModerationAction {
  _ModerationActionImpl({
    int? id,
    required int communityId,
    required String moderatorId,
    required String action,
    required String targetId,
    required String reason,
    required DateTime createdAt,
  }) : super._(
         id: id,
         communityId: communityId,
         moderatorId: moderatorId,
         action: action,
         targetId: targetId,
         reason: reason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ModerationAction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationAction copyWith({
    Object? id = _Undefined,
    int? communityId,
    String? moderatorId,
    String? action,
    String? targetId,
    String? reason,
    DateTime? createdAt,
  }) {
    return ModerationAction(
      id: id is int? ? id : this.id,
      communityId: communityId ?? this.communityId,
      moderatorId: moderatorId ?? this.moderatorId,
      action: action ?? this.action,
      targetId: targetId ?? this.targetId,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
