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

abstract class EventReminder
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventReminder._({
    this.id,
    required this.eventId,
    required this.userId,
    required this.eventTitle,
    required this.message,
    required this.dueAt,
    required this.dismissed,
  });

  factory EventReminder({
    int? id,
    required int eventId,
    required String userId,
    required String eventTitle,
    required String message,
    required DateTime dueAt,
    required bool dismissed,
  }) = _EventReminderImpl;

  factory EventReminder.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventReminder(
      id: jsonSerialization['id'] as int?,
      eventId: jsonSerialization['eventId'] as int,
      userId: jsonSerialization['userId'] as String,
      eventTitle: jsonSerialization['eventTitle'] as String,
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

  int eventId;

  String userId;

  String eventTitle;

  String message;

  DateTime dueAt;

  bool dismissed;

  /// Returns a shallow copy of this [EventReminder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventReminder copyWith({
    int? id,
    int? eventId,
    String? userId,
    String? eventTitle,
    String? message,
    DateTime? dueAt,
    bool? dismissed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventReminder',
      if (id != null) 'id': id,
      'eventId': eventId,
      'userId': userId,
      'eventTitle': eventTitle,
      'message': message,
      'dueAt': dueAt.toJson(),
      'dismissed': dismissed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventReminder',
      if (id != null) 'id': id,
      'eventId': eventId,
      'userId': userId,
      'eventTitle': eventTitle,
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

class _EventReminderImpl extends EventReminder {
  _EventReminderImpl({
    int? id,
    required int eventId,
    required String userId,
    required String eventTitle,
    required String message,
    required DateTime dueAt,
    required bool dismissed,
  }) : super._(
         id: id,
         eventId: eventId,
         userId: userId,
         eventTitle: eventTitle,
         message: message,
         dueAt: dueAt,
         dismissed: dismissed,
       );

  /// Returns a shallow copy of this [EventReminder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventReminder copyWith({
    Object? id = _Undefined,
    int? eventId,
    String? userId,
    String? eventTitle,
    String? message,
    DateTime? dueAt,
    bool? dismissed,
  }) {
    return EventReminder(
      id: id is int? ? id : this.id,
      eventId: eventId ?? this.eventId,
      userId: userId ?? this.userId,
      eventTitle: eventTitle ?? this.eventTitle,
      message: message ?? this.message,
      dueAt: dueAt ?? this.dueAt,
      dismissed: dismissed ?? this.dismissed,
    );
  }
}
