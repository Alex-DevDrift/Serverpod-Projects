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

abstract class MemberBalance
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MemberBalance._({
    required this.userId,
    required this.displayName,
    required this.netCents,
  });

  factory MemberBalance({
    required String userId,
    required String displayName,
    required int netCents,
  }) = _MemberBalanceImpl;

  factory MemberBalance.fromJson(Map<String, dynamic> jsonSerialization) {
    return MemberBalance(
      userId: jsonSerialization['userId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      netCents: jsonSerialization['netCents'] as int,
    );
  }

  String userId;

  String displayName;

  int netCents;

  /// Returns a shallow copy of this [MemberBalance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MemberBalance copyWith({
    String? userId,
    String? displayName,
    int? netCents,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MemberBalance',
      'userId': userId,
      'displayName': displayName,
      'netCents': netCents,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MemberBalance',
      'userId': userId,
      'displayName': displayName,
      'netCents': netCents,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MemberBalanceImpl extends MemberBalance {
  _MemberBalanceImpl({
    required String userId,
    required String displayName,
    required int netCents,
  }) : super._(
         userId: userId,
         displayName: displayName,
         netCents: netCents,
       );

  /// Returns a shallow copy of this [MemberBalance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MemberBalance copyWith({
    String? userId,
    String? displayName,
    int? netCents,
  }) {
    return MemberBalance(
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      netCents: netCents ?? this.netCents,
    );
  }
}
