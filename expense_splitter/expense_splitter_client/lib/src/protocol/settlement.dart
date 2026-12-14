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

abstract class Settlement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Settlement._({
    this.id,
    required this.groupId,
    required this.fromUserId,
    required this.toUserId,
    required this.amountCents,
    required this.note,
    required this.createdAt,
  });

  factory Settlement({
    int? id,
    required int groupId,
    required String fromUserId,
    required String toUserId,
    required int amountCents,
    required String note,
    required DateTime createdAt,
  }) = _SettlementImpl;

  factory Settlement.fromJson(Map<String, dynamic> jsonSerialization) {
    return Settlement(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      fromUserId: jsonSerialization['fromUserId'] as String,
      toUserId: jsonSerialization['toUserId'] as String,
      amountCents: jsonSerialization['amountCents'] as int,
      note: jsonSerialization['note'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int groupId;

  String fromUserId;

  String toUserId;

  int amountCents;

  String note;

  DateTime createdAt;

  /// Returns a shallow copy of this [Settlement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Settlement copyWith({
    int? id,
    int? groupId,
    String? fromUserId,
    String? toUserId,
    int? amountCents,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Settlement',
      if (id != null) 'id': id,
      'groupId': groupId,
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'amountCents': amountCents,
      'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Settlement',
      if (id != null) 'id': id,
      'groupId': groupId,
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'amountCents': amountCents,
      'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SettlementImpl extends Settlement {
  _SettlementImpl({
    int? id,
    required int groupId,
    required String fromUserId,
    required String toUserId,
    required int amountCents,
    required String note,
    required DateTime createdAt,
  }) : super._(
         id: id,
         groupId: groupId,
         fromUserId: fromUserId,
         toUserId: toUserId,
         amountCents: amountCents,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Settlement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Settlement copyWith({
    Object? id = _Undefined,
    int? groupId,
    String? fromUserId,
    String? toUserId,
    int? amountCents,
    String? note,
    DateTime? createdAt,
  }) {
    return Settlement(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      fromUserId: fromUserId ?? this.fromUserId,
      toUserId: toUserId ?? this.toUserId,
      amountCents: amountCents ?? this.amountCents,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
