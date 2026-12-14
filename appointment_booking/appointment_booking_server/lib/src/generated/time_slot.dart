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
import 'package:serverpod/serverpod.dart' as _is;

abstract class TimeSlot
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TimeSlot._({
    required this.startsAt,
    required this.endsAt,
    required this.available,
  });

  factory TimeSlot({
    required DateTime startsAt,
    required DateTime endsAt,
    required bool available,
  }) = _TimeSlotImpl;

  factory TimeSlot.fromJson(Map<String, dynamic> jsonSerialization) {
    return TimeSlot(
      startsAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startsAt'],
      ),
      endsAt: _is.DateTimeJsonExtension.fromJson(jsonSerialization['endsAt']),
      available: _is.BoolJsonExtension.fromJson(jsonSerialization['available']),
    );
  }

  DateTime startsAt;

  DateTime endsAt;

  bool available;

  /// Returns a shallow copy of this [TimeSlot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TimeSlot copyWith({
    DateTime? startsAt,
    DateTime? endsAt,
    bool? available,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TimeSlot',
      'startsAt': startsAt.toJson(),
      'endsAt': endsAt.toJson(),
      'available': available,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TimeSlot',
      'startsAt': startsAt.toJson(),
      'endsAt': endsAt.toJson(),
      'available': available,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _TimeSlotImpl extends TimeSlot {
  _TimeSlotImpl({
    required DateTime startsAt,
    required DateTime endsAt,
    required bool available,
  }) : super._(
         startsAt: startsAt,
         endsAt: endsAt,
         available: available,
       );

  /// Returns a shallow copy of this [TimeSlot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TimeSlot copyWith({
    DateTime? startsAt,
    DateTime? endsAt,
    bool? available,
  }) {
    return TimeSlot(
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      available: available ?? this.available,
    );
  }
}
