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
import 'package:attendance_checkin_client/src/protocol/protocol.dart'
    as _imrcvsju;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'attendance_session.dart' as _i4rxvz28;
import 'check_in.dart' as _if7ha0eo;

abstract class PresentListUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PresentListUpdate._({
    required this.session,
    required this.checkIns,
  });

  factory PresentListUpdate({
    required _i4rxvz28.AttendanceSession session,
    required List<_if7ha0eo.CheckIn> checkIns,
  }) = _PresentListUpdateImpl;

  factory PresentListUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return PresentListUpdate(
      session: _imrcvsju.Protocol().deserialize<_i4rxvz28.AttendanceSession>(
        jsonSerialization['session'],
      ),
      checkIns: _imrcvsju.Protocol().deserialize<List<_if7ha0eo.CheckIn>>(
        jsonSerialization['checkIns'],
      ),
    );
  }

  _i4rxvz28.AttendanceSession session;

  List<_if7ha0eo.CheckIn> checkIns;

  /// Returns a shallow copy of this [PresentListUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PresentListUpdate copyWith({
    _i4rxvz28.AttendanceSession? session,
    List<_if7ha0eo.CheckIn>? checkIns,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PresentListUpdate',
      'session': session.toJson(),
      'checkIns': checkIns.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PresentListUpdate',
      'session': session.toJsonForProtocol(),
      'checkIns': checkIns.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PresentListUpdateImpl extends PresentListUpdate {
  _PresentListUpdateImpl({
    required _i4rxvz28.AttendanceSession session,
    required List<_if7ha0eo.CheckIn> checkIns,
  }) : super._(
         session: session,
         checkIns: checkIns,
       );

  /// Returns a shallow copy of this [PresentListUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PresentListUpdate copyWith({
    _i4rxvz28.AttendanceSession? session,
    List<_if7ha0eo.CheckIn>? checkIns,
  }) {
    return PresentListUpdate(
      session: session ?? this.session.copyWith(),
      checkIns: checkIns ?? this.checkIns.map((e0) => e0.copyWith()).toList(),
    );
  }
}
