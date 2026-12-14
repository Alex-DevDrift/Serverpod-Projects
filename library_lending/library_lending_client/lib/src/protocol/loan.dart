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

abstract class Loan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Loan._({
    this.id,
    required this.itemId,
    required this.memberId,
    required this.issuedByUserId,
    required this.issuedAt,
    required this.dueAt,
    this.returnedAt,
    required this.isOverdue,
  });

  factory Loan({
    int? id,
    required int itemId,
    required String memberId,
    required String issuedByUserId,
    required DateTime issuedAt,
    required DateTime dueAt,
    DateTime? returnedAt,
    required bool isOverdue,
  }) = _LoanImpl;

  factory Loan.fromJson(Map<String, dynamic> jsonSerialization) {
    return Loan(
      id: jsonSerialization['id'] as int?,
      itemId: jsonSerialization['itemId'] as int,
      memberId: jsonSerialization['memberId'] as String,
      issuedByUserId: jsonSerialization['issuedByUserId'] as String,
      issuedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['issuedAt'],
      ),
      dueAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
      returnedAt: jsonSerialization['returnedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['returnedAt'],
            ),
      isOverdue: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isOverdue'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int itemId;

  String memberId;

  String issuedByUserId;

  DateTime issuedAt;

  DateTime dueAt;

  DateTime? returnedAt;

  bool isOverdue;

  /// Returns a shallow copy of this [Loan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Loan copyWith({
    int? id,
    int? itemId,
    String? memberId,
    String? issuedByUserId,
    DateTime? issuedAt,
    DateTime? dueAt,
    DateTime? returnedAt = const _isc.$UndefinedDateTime(),
    bool? isOverdue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Loan',
      if (id != null) 'id': id,
      'itemId': itemId,
      'memberId': memberId,
      'issuedByUserId': issuedByUserId,
      'issuedAt': issuedAt.toJson(),
      'dueAt': dueAt.toJson(),
      if (returnedAt != null) 'returnedAt': returnedAt?.toJson(),
      'isOverdue': isOverdue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Loan',
      if (id != null) 'id': id,
      'itemId': itemId,
      'memberId': memberId,
      'issuedByUserId': issuedByUserId,
      'issuedAt': issuedAt.toJson(),
      'dueAt': dueAt.toJson(),
      if (returnedAt != null) 'returnedAt': returnedAt?.toJson(),
      'isOverdue': isOverdue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LoanImpl extends Loan {
  _LoanImpl({
    int? id,
    required int itemId,
    required String memberId,
    required String issuedByUserId,
    required DateTime issuedAt,
    required DateTime dueAt,
    DateTime? returnedAt,
    required bool isOverdue,
  }) : super._(
         id: id,
         itemId: itemId,
         memberId: memberId,
         issuedByUserId: issuedByUserId,
         issuedAt: issuedAt,
         dueAt: dueAt,
         returnedAt: returnedAt,
         isOverdue: isOverdue,
       );

  /// Returns a shallow copy of this [Loan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Loan copyWith({
    Object? id = _Undefined,
    int? itemId,
    String? memberId,
    String? issuedByUserId,
    DateTime? issuedAt,
    DateTime? dueAt,
    DateTime? returnedAt = const _isc.$UndefinedDateTime(),
    bool? isOverdue,
  }) {
    return Loan(
      id: id is int? ? id : this.id,
      itemId: itemId ?? this.itemId,
      memberId: memberId ?? this.memberId,
      issuedByUserId: issuedByUserId ?? this.issuedByUserId,
      issuedAt: issuedAt ?? this.issuedAt,
      dueAt: dueAt ?? this.dueAt,
      returnedAt: returnedAt is _isc.UndefinedSentinel
          ? this.returnedAt
          : returnedAt,
      isOverdue: isOverdue ?? this.isOverdue,
    );
  }
}
