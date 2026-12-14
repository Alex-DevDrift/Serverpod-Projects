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

abstract class OverdueFlagPayload
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OverdueFlagPayload._({required this.loanId});

  factory OverdueFlagPayload({required int loanId}) = _OverdueFlagPayloadImpl;

  factory OverdueFlagPayload.fromJson(Map<String, dynamic> jsonSerialization) {
    return OverdueFlagPayload(loanId: jsonSerialization['loanId'] as int);
  }

  int loanId;

  /// Returns a shallow copy of this [OverdueFlagPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OverdueFlagPayload copyWith({int? loanId});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OverdueFlagPayload',
      'loanId': loanId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OverdueFlagPayload',
      'loanId': loanId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OverdueFlagPayloadImpl extends OverdueFlagPayload {
  _OverdueFlagPayloadImpl({required int loanId}) : super._(loanId: loanId);

  /// Returns a shallow copy of this [OverdueFlagPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OverdueFlagPayload copyWith({int? loanId}) {
    return OverdueFlagPayload(loanId: loanId ?? this.loanId);
  }
}
