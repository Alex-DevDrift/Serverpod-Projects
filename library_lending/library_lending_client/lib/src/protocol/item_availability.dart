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
import 'package:library_lending_client/src/protocol/protocol.dart' as _ivrgk1ic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'item.dart' as _ishpodxn;

abstract class ItemAvailability
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ItemAvailability._({
    required this.item,
    required this.availableCopies,
    required this.activeLoans,
  });

  factory ItemAvailability({
    required _ishpodxn.Item item,
    required int availableCopies,
    required int activeLoans,
  }) = _ItemAvailabilityImpl;

  factory ItemAvailability.fromJson(Map<String, dynamic> jsonSerialization) {
    return ItemAvailability(
      item: _ivrgk1ic.Protocol().deserialize<_ishpodxn.Item>(
        jsonSerialization['item'],
      ),
      availableCopies: jsonSerialization['availableCopies'] as int,
      activeLoans: jsonSerialization['activeLoans'] as int,
    );
  }

  _ishpodxn.Item item;

  int availableCopies;

  int activeLoans;

  /// Returns a shallow copy of this [ItemAvailability]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ItemAvailability copyWith({
    _ishpodxn.Item? item,
    int? availableCopies,
    int? activeLoans,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ItemAvailability',
      'item': item.toJson(),
      'availableCopies': availableCopies,
      'activeLoans': activeLoans,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ItemAvailability',
      'item': item.toJsonForProtocol(),
      'availableCopies': availableCopies,
      'activeLoans': activeLoans,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ItemAvailabilityImpl extends ItemAvailability {
  _ItemAvailabilityImpl({
    required _ishpodxn.Item item,
    required int availableCopies,
    required int activeLoans,
  }) : super._(
         item: item,
         availableCopies: availableCopies,
         activeLoans: activeLoans,
       );

  /// Returns a shallow copy of this [ItemAvailability]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ItemAvailability copyWith({
    _ishpodxn.Item? item,
    int? availableCopies,
    int? activeLoans,
  }) {
    return ItemAvailability(
      item: item ?? this.item.copyWith(),
      availableCopies: availableCopies ?? this.availableCopies,
      activeLoans: activeLoans ?? this.activeLoans,
    );
  }
}
