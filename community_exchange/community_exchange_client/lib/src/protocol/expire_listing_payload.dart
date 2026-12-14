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

abstract class ExpireListingPayload
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpireListingPayload._({required this.listingId});

  factory ExpireListingPayload({required int listingId}) =
      _ExpireListingPayloadImpl;

  factory ExpireListingPayload.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ExpireListingPayload(
      listingId: jsonSerialization['listingId'] as int,
    );
  }

  int listingId;

  /// Returns a shallow copy of this [ExpireListingPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpireListingPayload copyWith({int? listingId});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpireListingPayload',
      'listingId': listingId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpireListingPayload',
      'listingId': listingId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ExpireListingPayloadImpl extends ExpireListingPayload {
  _ExpireListingPayloadImpl({required int listingId})
    : super._(listingId: listingId);

  /// Returns a shallow copy of this [ExpireListingPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpireListingPayload copyWith({int? listingId}) {
    return ExpireListingPayload(listingId: listingId ?? this.listingId);
  }
}
