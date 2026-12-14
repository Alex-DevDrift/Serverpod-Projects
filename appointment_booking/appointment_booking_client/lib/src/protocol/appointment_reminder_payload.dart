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

abstract class AppointmentReminderPayload
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppointmentReminderPayload._({required this.appointmentId});

  factory AppointmentReminderPayload({required int appointmentId}) =
      _AppointmentReminderPayloadImpl;

  factory AppointmentReminderPayload.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AppointmentReminderPayload(
      appointmentId: jsonSerialization['appointmentId'] as int,
    );
  }

  int appointmentId;

  /// Returns a shallow copy of this [AppointmentReminderPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppointmentReminderPayload copyWith({int? appointmentId});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppointmentReminderPayload',
      'appointmentId': appointmentId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppointmentReminderPayload',
      'appointmentId': appointmentId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AppointmentReminderPayloadImpl extends AppointmentReminderPayload {
  _AppointmentReminderPayloadImpl({required int appointmentId})
    : super._(appointmentId: appointmentId);

  /// Returns a shallow copy of this [AppointmentReminderPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppointmentReminderPayload copyWith({int? appointmentId}) {
    return AppointmentReminderPayload(
      appointmentId: appointmentId ?? this.appointmentId,
    );
  }
}
