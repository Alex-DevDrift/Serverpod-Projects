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
import 'package:expense_splitter_server/src/generated/protocol.dart'
    as _iw8jewiy;
import 'package:serverpod/serverpod.dart' as _is;
import 'expense.dart' as _i46d3r1q;
import 'expense_share.dart' as _i6lv7tbp;

abstract class ExpenseWithShares
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ExpenseWithShares._({
    required this.expense,
    required this.shares,
  });

  factory ExpenseWithShares({
    required _i46d3r1q.Expense expense,
    required List<_i6lv7tbp.ExpenseShare> shares,
  }) = _ExpenseWithSharesImpl;

  factory ExpenseWithShares.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpenseWithShares(
      expense: _iw8jewiy.Protocol().deserialize<_i46d3r1q.Expense>(
        jsonSerialization['expense'],
      ),
      shares: _iw8jewiy.Protocol().deserialize<List<_i6lv7tbp.ExpenseShare>>(
        jsonSerialization['shares'],
      ),
    );
  }

  _i46d3r1q.Expense expense;

  List<_i6lv7tbp.ExpenseShare> shares;

  /// Returns a shallow copy of this [ExpenseWithShares]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExpenseWithShares copyWith({
    _i46d3r1q.Expense? expense,
    List<_i6lv7tbp.ExpenseShare>? shares,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpenseWithShares',
      'expense': expense.toJson(),
      'shares': shares.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpenseWithShares',
      'expense': expense.toJsonForProtocol(),
      'shares': shares.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _ExpenseWithSharesImpl extends ExpenseWithShares {
  _ExpenseWithSharesImpl({
    required _i46d3r1q.Expense expense,
    required List<_i6lv7tbp.ExpenseShare> shares,
  }) : super._(
         expense: expense,
         shares: shares,
       );

  /// Returns a shallow copy of this [ExpenseWithShares]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExpenseWithShares copyWith({
    _i46d3r1q.Expense? expense,
    List<_i6lv7tbp.ExpenseShare>? shares,
  }) {
    return ExpenseWithShares(
      expense: expense ?? this.expense.copyWith(),
      shares: shares ?? this.shares.map((e0) => e0.copyWith()).toList(),
    );
  }
}
