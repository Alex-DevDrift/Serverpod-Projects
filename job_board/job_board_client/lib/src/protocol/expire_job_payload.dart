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

abstract class ExpireJobPayload
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpireJobPayload._({required this.jobPostId});

  factory ExpireJobPayload({required int jobPostId}) = _ExpireJobPayloadImpl;

  factory ExpireJobPayload.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpireJobPayload(jobPostId: jsonSerialization['jobPostId'] as int);
  }

  int jobPostId;

  /// Returns a shallow copy of this [ExpireJobPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpireJobPayload copyWith({int? jobPostId});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpireJobPayload',
      'jobPostId': jobPostId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpireJobPayload',
      'jobPostId': jobPostId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ExpireJobPayloadImpl extends ExpireJobPayload {
  _ExpireJobPayloadImpl({required int jobPostId})
    : super._(jobPostId: jobPostId);

  /// Returns a shallow copy of this [ExpireJobPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpireJobPayload copyWith({int? jobPostId}) {
    return ExpireJobPayload(jobPostId: jobPostId ?? this.jobPostId);
  }
}
