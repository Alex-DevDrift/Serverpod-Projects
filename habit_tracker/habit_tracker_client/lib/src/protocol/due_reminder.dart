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

abstract class DueReminder
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DueReminder._({
    this.id,
    required this.ownerId,
    required this.habitId,
    required this.habitName,
    required this.message,
    required this.dueAt,
    required this.dismissed,
  });

  factory DueReminder({
    int? id,
    required String ownerId,
    required int habitId,
    required String habitName,
    required String message,
    required DateTime dueAt,
    required bool dismissed,
  }) = _DueReminderImpl;

  factory DueReminder.fromJson(Map<String, dynamic> jsonSerialization) {
    return DueReminder(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as String,
      habitId: jsonSerialization['habitId'] as int,
      habitName: jsonSerialization['habitName'] as String,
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

  String ownerId;

  int habitId;

  String habitName;

  String message;

  DateTime dueAt;

  bool dismissed;

  /// Returns a shallow copy of this [DueReminder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DueReminder copyWith({
    int? id,
    String? ownerId,
    int? habitId,
    String? habitName,
    String? message,
    DateTime? dueAt,
    bool? dismissed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DueReminder',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'habitId': habitId,
      'habitName': habitName,
      'message': message,
      'dueAt': dueAt.toJson(),
      'dismissed': dismissed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DueReminder',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'habitId': habitId,
      'habitName': habitName,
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

class _DueReminderImpl extends DueReminder {
  _DueReminderImpl({
    int? id,
    required String ownerId,
    required int habitId,
    required String habitName,
    required String message,
    required DateTime dueAt,
    required bool dismissed,
  }) : super._(
         id: id,
         ownerId: ownerId,
         habitId: habitId,
         habitName: habitName,
         message: message,
         dueAt: dueAt,
         dismissed: dismissed,
       );

  /// Returns a shallow copy of this [DueReminder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DueReminder copyWith({
    Object? id = _Undefined,
    String? ownerId,
    int? habitId,
    String? habitName,
    String? message,
    DateTime? dueAt,
    bool? dismissed,
  }) {
    return DueReminder(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      habitId: habitId ?? this.habitId,
      habitName: habitName ?? this.habitName,
      message: message ?? this.message,
      dueAt: dueAt ?? this.dueAt,
      dismissed: dismissed ?? this.dismissed,
    );
  }
}
