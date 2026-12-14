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

abstract class ReminderPayload
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReminderPayload._({
    required this.habitId,
    required this.ownerId,
  });

  factory ReminderPayload({
    required int habitId,
    required String ownerId,
  }) = _ReminderPayloadImpl;

  factory ReminderPayload.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReminderPayload(
      habitId: jsonSerialization['habitId'] as int,
      ownerId: jsonSerialization['ownerId'] as String,
    );
  }

  int habitId;

  String ownerId;

  /// Returns a shallow copy of this [ReminderPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReminderPayload copyWith({
    int? habitId,
    String? ownerId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReminderPayload',
      'habitId': habitId,
      'ownerId': ownerId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReminderPayload',
      'habitId': habitId,
      'ownerId': ownerId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ReminderPayloadImpl extends ReminderPayload {
  _ReminderPayloadImpl({
    required int habitId,
    required String ownerId,
  }) : super._(
         habitId: habitId,
         ownerId: ownerId,
       );

  /// Returns a shallow copy of this [ReminderPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReminderPayload copyWith({
    int? habitId,
    String? ownerId,
  }) {
    return ReminderPayload(
      habitId: habitId ?? this.habitId,
      ownerId: ownerId ?? this.ownerId,
    );
  }
}
