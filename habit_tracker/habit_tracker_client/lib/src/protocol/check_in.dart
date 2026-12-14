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

abstract class CheckIn
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CheckIn._({
    this.id,
    required this.habitId,
    required this.ownerId,
    required this.date,
    required this.done,
    required this.updatedAt,
  });

  factory CheckIn({
    int? id,
    required int habitId,
    required String ownerId,
    required String date,
    required bool done,
    required DateTime updatedAt,
  }) = _CheckInImpl;

  factory CheckIn.fromJson(Map<String, dynamic> jsonSerialization) {
    return CheckIn(
      id: jsonSerialization['id'] as int?,
      habitId: jsonSerialization['habitId'] as int,
      ownerId: jsonSerialization['ownerId'] as String,
      date: jsonSerialization['date'] as String,
      done: _isc.BoolJsonExtension.fromJson(jsonSerialization['done']),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int habitId;

  String ownerId;

  String date;

  bool done;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CheckIn copyWith({
    int? id,
    int? habitId,
    String? ownerId,
    String? date,
    bool? done,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CheckIn',
      if (id != null) 'id': id,
      'habitId': habitId,
      'ownerId': ownerId,
      'date': date,
      'done': done,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CheckIn',
      if (id != null) 'id': id,
      'habitId': habitId,
      'ownerId': ownerId,
      'date': date,
      'done': done,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CheckInImpl extends CheckIn {
  _CheckInImpl({
    int? id,
    required int habitId,
    required String ownerId,
    required String date,
    required bool done,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         habitId: habitId,
         ownerId: ownerId,
         date: date,
         done: done,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CheckIn copyWith({
    Object? id = _Undefined,
    int? habitId,
    String? ownerId,
    String? date,
    bool? done,
    DateTime? updatedAt,
  }) {
    return CheckIn(
      id: id is int? ? id : this.id,
      habitId: habitId ?? this.habitId,
      ownerId: ownerId ?? this.ownerId,
      date: date ?? this.date,
      done: done ?? this.done,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
