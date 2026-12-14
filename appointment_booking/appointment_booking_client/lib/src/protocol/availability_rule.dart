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

abstract class AvailabilityRule
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AvailabilityRule._({
    this.id,
    required this.providerId,
    required this.weekday,
    required this.startMinute,
    required this.endMinute,
    required this.slotMinutes,
  });

  factory AvailabilityRule({
    int? id,
    required int providerId,
    required int weekday,
    required int startMinute,
    required int endMinute,
    required int slotMinutes,
  }) = _AvailabilityRuleImpl;

  factory AvailabilityRule.fromJson(Map<String, dynamic> jsonSerialization) {
    return AvailabilityRule(
      id: jsonSerialization['id'] as int?,
      providerId: jsonSerialization['providerId'] as int,
      weekday: jsonSerialization['weekday'] as int,
      startMinute: jsonSerialization['startMinute'] as int,
      endMinute: jsonSerialization['endMinute'] as int,
      slotMinutes: jsonSerialization['slotMinutes'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int providerId;

  int weekday;

  int startMinute;

  int endMinute;

  int slotMinutes;

  /// Returns a shallow copy of this [AvailabilityRule]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AvailabilityRule copyWith({
    int? id,
    int? providerId,
    int? weekday,
    int? startMinute,
    int? endMinute,
    int? slotMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AvailabilityRule',
      if (id != null) 'id': id,
      'providerId': providerId,
      'weekday': weekday,
      'startMinute': startMinute,
      'endMinute': endMinute,
      'slotMinutes': slotMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AvailabilityRule',
      if (id != null) 'id': id,
      'providerId': providerId,
      'weekday': weekday,
      'startMinute': startMinute,
      'endMinute': endMinute,
      'slotMinutes': slotMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AvailabilityRuleImpl extends AvailabilityRule {
  _AvailabilityRuleImpl({
    int? id,
    required int providerId,
    required int weekday,
    required int startMinute,
    required int endMinute,
    required int slotMinutes,
  }) : super._(
         id: id,
         providerId: providerId,
         weekday: weekday,
         startMinute: startMinute,
         endMinute: endMinute,
         slotMinutes: slotMinutes,
       );

  /// Returns a shallow copy of this [AvailabilityRule]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AvailabilityRule copyWith({
    Object? id = _Undefined,
    int? providerId,
    int? weekday,
    int? startMinute,
    int? endMinute,
    int? slotMinutes,
  }) {
    return AvailabilityRule(
      id: id is int? ? id : this.id,
      providerId: providerId ?? this.providerId,
      weekday: weekday ?? this.weekday,
      startMinute: startMinute ?? this.startMinute,
      endMinute: endMinute ?? this.endMinute,
      slotMinutes: slotMinutes ?? this.slotMinutes,
    );
  }
}
