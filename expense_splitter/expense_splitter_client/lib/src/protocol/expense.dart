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

abstract class Expense
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Expense._({
    this.id,
    required this.groupId,
    required this.payerId,
    required this.title,
    required this.amountCents,
    required this.splitType,
    required this.createdAt,
  });

  factory Expense({
    int? id,
    required int groupId,
    required String payerId,
    required String title,
    required int amountCents,
    required String splitType,
    required DateTime createdAt,
  }) = _ExpenseImpl;

  factory Expense.fromJson(Map<String, dynamic> jsonSerialization) {
    return Expense(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      payerId: jsonSerialization['payerId'] as String,
      title: jsonSerialization['title'] as String,
      amountCents: jsonSerialization['amountCents'] as int,
      splitType: jsonSerialization['splitType'] as String,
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

  String payerId;

  String title;

  int amountCents;

  String splitType;

  DateTime createdAt;

  /// Returns a shallow copy of this [Expense]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Expense copyWith({
    int? id,
    int? groupId,
    String? payerId,
    String? title,
    int? amountCents,
    String? splitType,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Expense',
      if (id != null) 'id': id,
      'groupId': groupId,
      'payerId': payerId,
      'title': title,
      'amountCents': amountCents,
      'splitType': splitType,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Expense',
      if (id != null) 'id': id,
      'groupId': groupId,
      'payerId': payerId,
      'title': title,
      'amountCents': amountCents,
      'splitType': splitType,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExpenseImpl extends Expense {
  _ExpenseImpl({
    int? id,
    required int groupId,
    required String payerId,
    required String title,
    required int amountCents,
    required String splitType,
    required DateTime createdAt,
  }) : super._(
         id: id,
         groupId: groupId,
         payerId: payerId,
         title: title,
         amountCents: amountCents,
         splitType: splitType,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Expense]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Expense copyWith({
    Object? id = _Undefined,
    int? groupId,
    String? payerId,
    String? title,
    int? amountCents,
    String? splitType,
    DateTime? createdAt,
  }) {
    return Expense(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      payerId: payerId ?? this.payerId,
      title: title ?? this.title,
      amountCents: amountCents ?? this.amountCents,
      splitType: splitType ?? this.splitType,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
