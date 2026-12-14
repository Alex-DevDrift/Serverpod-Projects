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

abstract class Habit
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Habit._({
    this.id,
    required this.ownerId,
    required this.name,
    required this.target,
    this.reminderTime,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Habit({
    int? id,
    required String ownerId,
    required String name,
    required String target,
    String? reminderTime,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _HabitImpl;

  factory Habit.fromJson(Map<String, dynamic> jsonSerialization) {
    return Habit(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as String,
      name: jsonSerialization['name'] as String,
      target: jsonSerialization['target'] as String,
      reminderTime: jsonSerialization['reminderTime'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String ownerId;

  String name;

  String target;

  String? reminderTime;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Habit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Habit copyWith({
    int? id,
    String? ownerId,
    String? name,
    String? target,
    String? reminderTime,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Habit',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'name': name,
      'target': target,
      if (reminderTime != null) 'reminderTime': reminderTime,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Habit',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'name': name,
      'target': target,
      if (reminderTime != null) 'reminderTime': reminderTime,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HabitImpl extends Habit {
  _HabitImpl({
    int? id,
    required String ownerId,
    required String name,
    required String target,
    String? reminderTime,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         name: name,
         target: target,
         reminderTime: reminderTime,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Habit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Habit copyWith({
    Object? id = _Undefined,
    String? ownerId,
    String? name,
    String? target,
    Object? reminderTime = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Habit(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      target: target ?? this.target,
      reminderTime: reminderTime is String? ? reminderTime : this.reminderTime,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
