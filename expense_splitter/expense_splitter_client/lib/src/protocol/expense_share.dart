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

abstract class ExpenseShare
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpenseShare._({
    this.id,
    required this.expenseId,
    required this.userId,
    required this.shareCents,
  });

  factory ExpenseShare({
    int? id,
    required int expenseId,
    required String userId,
    required int shareCents,
  }) = _ExpenseShareImpl;

  factory ExpenseShare.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpenseShare(
      id: jsonSerialization['id'] as int?,
      expenseId: jsonSerialization['expenseId'] as int,
      userId: jsonSerialization['userId'] as String,
      shareCents: jsonSerialization['shareCents'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int expenseId;

  String userId;

  int shareCents;

  /// Returns a shallow copy of this [ExpenseShare]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpenseShare copyWith({
    int? id,
    int? expenseId,
    String? userId,
    int? shareCents,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpenseShare',
      if (id != null) 'id': id,
      'expenseId': expenseId,
      'userId': userId,
      'shareCents': shareCents,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpenseShare',
      if (id != null) 'id': id,
      'expenseId': expenseId,
      'userId': userId,
      'shareCents': shareCents,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExpenseShareImpl extends ExpenseShare {
  _ExpenseShareImpl({
    int? id,
    required int expenseId,
    required String userId,
    required int shareCents,
  }) : super._(
         id: id,
         expenseId: expenseId,
         userId: userId,
         shareCents: shareCents,
       );

  /// Returns a shallow copy of this [ExpenseShare]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpenseShare copyWith({
    Object? id = _Undefined,
    int? expenseId,
    String? userId,
    int? shareCents,
  }) {
    return ExpenseShare(
      id: id is int? ? id : this.id,
      expenseId: expenseId ?? this.expenseId,
      userId: userId ?? this.userId,
      shareCents: shareCents ?? this.shareCents,
    );
  }
}
