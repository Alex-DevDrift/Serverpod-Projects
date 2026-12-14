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
import 'package:expense_splitter_client/src/protocol/protocol.dart'
    as _i4fsxfe3;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'member_balance.dart' as _iqlvsnfo;
import 'simplified_transfer.dart' as _iv90v3e0;

abstract class GroupBalancesSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GroupBalancesSummary._({
    required this.balances,
    required this.transfers,
  });

  factory GroupBalancesSummary({
    required List<_iqlvsnfo.MemberBalance> balances,
    required List<_iv90v3e0.SimplifiedTransfer> transfers,
  }) = _GroupBalancesSummaryImpl;

  factory GroupBalancesSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return GroupBalancesSummary(
      balances: _i4fsxfe3.Protocol().deserialize<List<_iqlvsnfo.MemberBalance>>(
        jsonSerialization['balances'],
      ),
      transfers: _i4fsxfe3.Protocol()
          .deserialize<List<_iv90v3e0.SimplifiedTransfer>>(
            jsonSerialization['transfers'],
          ),
    );
  }

  List<_iqlvsnfo.MemberBalance> balances;

  List<_iv90v3e0.SimplifiedTransfer> transfers;

  /// Returns a shallow copy of this [GroupBalancesSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GroupBalancesSummary copyWith({
    List<_iqlvsnfo.MemberBalance>? balances,
    List<_iv90v3e0.SimplifiedTransfer>? transfers,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupBalancesSummary',
      'balances': balances.toJson(valueToJson: (v) => v.toJson()),
      'transfers': transfers.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GroupBalancesSummary',
      'balances': balances.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'transfers': transfers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _GroupBalancesSummaryImpl extends GroupBalancesSummary {
  _GroupBalancesSummaryImpl({
    required List<_iqlvsnfo.MemberBalance> balances,
    required List<_iv90v3e0.SimplifiedTransfer> transfers,
  }) : super._(
         balances: balances,
         transfers: transfers,
       );

  /// Returns a shallow copy of this [GroupBalancesSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GroupBalancesSummary copyWith({
    List<_iqlvsnfo.MemberBalance>? balances,
    List<_iv90v3e0.SimplifiedTransfer>? transfers,
  }) {
    return GroupBalancesSummary(
      balances: balances ?? this.balances.map((e0) => e0.copyWith()).toList(),
      transfers:
          transfers ?? this.transfers.map((e0) => e0.copyWith()).toList(),
    );
  }
}
