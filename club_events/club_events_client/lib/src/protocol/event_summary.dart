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
import 'package:club_events_client/src/protocol/protocol.dart' as _ihrq7dmb;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'event.dart' as _iu57571s;

abstract class EventSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventSummary._({
    required this.event,
    required this.goingCount,
    required this.waitlistedCount,
    this.myStatus,
  });

  factory EventSummary({
    required _iu57571s.Event event,
    required int goingCount,
    required int waitlistedCount,
    String? myStatus,
  }) = _EventSummaryImpl;

  factory EventSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventSummary(
      event: _ihrq7dmb.Protocol().deserialize<_iu57571s.Event>(
        jsonSerialization['event'],
      ),
      goingCount: jsonSerialization['goingCount'] as int,
      waitlistedCount: jsonSerialization['waitlistedCount'] as int,
      myStatus: jsonSerialization['myStatus'] as String?,
    );
  }

  _iu57571s.Event event;

  int goingCount;

  int waitlistedCount;

  String? myStatus;

  /// Returns a shallow copy of this [EventSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventSummary copyWith({
    _iu57571s.Event? event,
    int? goingCount,
    int? waitlistedCount,
    String? myStatus,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventSummary',
      'event': event.toJson(),
      'goingCount': goingCount,
      'waitlistedCount': waitlistedCount,
      if (myStatus != null) 'myStatus': myStatus,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventSummary',
      'event': event.toJsonForProtocol(),
      'goingCount': goingCount,
      'waitlistedCount': waitlistedCount,
      if (myStatus != null) 'myStatus': myStatus,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventSummaryImpl extends EventSummary {
  _EventSummaryImpl({
    required _iu57571s.Event event,
    required int goingCount,
    required int waitlistedCount,
    String? myStatus,
  }) : super._(
         event: event,
         goingCount: goingCount,
         waitlistedCount: waitlistedCount,
         myStatus: myStatus,
       );

  /// Returns a shallow copy of this [EventSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventSummary copyWith({
    _iu57571s.Event? event,
    int? goingCount,
    int? waitlistedCount,
    Object? myStatus = _Undefined,
  }) {
    return EventSummary(
      event: event ?? this.event.copyWith(),
      goingCount: goingCount ?? this.goingCount,
      waitlistedCount: waitlistedCount ?? this.waitlistedCount,
      myStatus: myStatus is String? ? myStatus : this.myStatus,
    );
  }
}
