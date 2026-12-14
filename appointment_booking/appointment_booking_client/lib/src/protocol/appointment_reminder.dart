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

abstract class AppointmentReminder
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppointmentReminder._({
    this.id,
    required this.appointmentId,
    required this.userId,
    required this.message,
    required this.dueAt,
    required this.dismissed,
  });

  factory AppointmentReminder({
    int? id,
    required int appointmentId,
    required String userId,
    required String message,
    required DateTime dueAt,
    required bool dismissed,
  }) = _AppointmentReminderImpl;

  factory AppointmentReminder.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppointmentReminder(
      id: jsonSerialization['id'] as int?,
      appointmentId: jsonSerialization['appointmentId'] as int,
      userId: jsonSerialization['userId'] as String,
      message: jsonSerialization['message'] as String,
      dueAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
      dismissed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['dismissed'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int appointmentId;

  String userId;

  String message;

  DateTime dueAt;

  bool dismissed;

  /// Returns a shallow copy of this [AppointmentReminder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppointmentReminder copyWith({
    int? id,
    int? appointmentId,
    String? userId,
    String? message,
    DateTime? dueAt,
    bool? dismissed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppointmentReminder',
      if (id != null) 'id': id,
      'appointmentId': appointmentId,
      'userId': userId,
      'message': message,
      'dueAt': dueAt.toJson(),
      'dismissed': dismissed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppointmentReminder',
      if (id != null) 'id': id,
      'appointmentId': appointmentId,
      'userId': userId,
      'message': message,
      'dueAt': dueAt.toJson(),
      'dismissed': dismissed,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppointmentReminderImpl extends AppointmentReminder {
  _AppointmentReminderImpl({
    int? id,
    required int appointmentId,
    required String userId,
    required String message,
    required DateTime dueAt,
    required bool dismissed,
  }) : super._(
         id: id,
         appointmentId: appointmentId,
         userId: userId,
         message: message,
         dueAt: dueAt,
         dismissed: dismissed,
       );

  /// Returns a shallow copy of this [AppointmentReminder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppointmentReminder copyWith({
    Object? id = _Undefined,
    int? appointmentId,
    String? userId,
    String? message,
    DateTime? dueAt,
    bool? dismissed,
  }) {
    return AppointmentReminder(
      id: id is int? ? id : this.id,
      appointmentId: appointmentId ?? this.appointmentId,
      userId: userId ?? this.userId,
      message: message ?? this.message,
      dueAt: dueAt ?? this.dueAt,
      dismissed: dismissed ?? this.dismissed,
    );
  }
}
