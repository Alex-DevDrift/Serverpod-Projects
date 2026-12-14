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

abstract class AttendanceSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AttendanceSession._({
    this.id,
    required this.organiserId,
    required this.title,
    required this.code,
    required this.status,
    required this.expiresAt,
    required this.createdAt,
  });

  factory AttendanceSession({
    int? id,
    required String organiserId,
    required String title,
    required String code,
    required String status,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) = _AttendanceSessionImpl;

  factory AttendanceSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return AttendanceSession(
      id: jsonSerialization['id'] as int?,
      organiserId: jsonSerialization['organiserId'] as String,
      title: jsonSerialization['title'] as String,
      code: jsonSerialization['code'] as String,
      status: jsonSerialization['status'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String organiserId;

  String title;

  String code;

  String status;

  DateTime expiresAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [AttendanceSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AttendanceSession copyWith({
    int? id,
    String? organiserId,
    String? title,
    String? code,
    String? status,
    DateTime? expiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttendanceSession',
      if (id != null) 'id': id,
      'organiserId': organiserId,
      'title': title,
      'code': code,
      'status': status,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AttendanceSession',
      if (id != null) 'id': id,
      'organiserId': organiserId,
      'title': title,
      'code': code,
      'status': status,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AttendanceSessionImpl extends AttendanceSession {
  _AttendanceSessionImpl({
    int? id,
    required String organiserId,
    required String title,
    required String code,
    required String status,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         organiserId: organiserId,
         title: title,
         code: code,
         status: status,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AttendanceSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AttendanceSession copyWith({
    Object? id = _Undefined,
    String? organiserId,
    String? title,
    String? code,
    String? status,
    DateTime? expiresAt,
    DateTime? createdAt,
  }) {
    return AttendanceSession(
      id: id is int? ? id : this.id,
      organiserId: organiserId ?? this.organiserId,
      title: title ?? this.title,
      code: code ?? this.code,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
