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
import 'dart:typed_data' as _idt;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Event
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Event._({
    this.id,
    required this.organiserId,
    required this.title,
    required this.description,
    required this.venueZone,
    required this.startsAt,
    required this.endsAt,
    required this.capacity,
    this.photoMimeType,
    this.photoBytes,
    required this.createdAt,
  });

  factory Event({
    int? id,
    required String organiserId,
    required String title,
    required String description,
    required String venueZone,
    required DateTime startsAt,
    required DateTime endsAt,
    required int capacity,
    String? photoMimeType,
    _idt.ByteData? photoBytes,
    required DateTime createdAt,
  }) = _EventImpl;

  factory Event.fromJson(Map<String, dynamic> jsonSerialization) {
    return Event(
      id: jsonSerialization['id'] as int?,
      organiserId: jsonSerialization['organiserId'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      venueZone: jsonSerialization['venueZone'] as String,
      startsAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startsAt'],
      ),
      endsAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endsAt']),
      capacity: jsonSerialization['capacity'] as int,
      photoMimeType: jsonSerialization['photoMimeType'] as String?,
      photoBytes: jsonSerialization['photoBytes'] == null
          ? null
          : _isc.ByteDataJsonExtension.fromJson(
              jsonSerialization['photoBytes'],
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

  String description;

  String venueZone;

  DateTime startsAt;

  DateTime endsAt;

  int capacity;

  String? photoMimeType;

  _idt.ByteData? photoBytes;

  DateTime createdAt;

  /// Returns a shallow copy of this [Event]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Event copyWith({
    int? id,
    String? organiserId,
    String? title,
    String? description,
    String? venueZone,
    DateTime? startsAt,
    DateTime? endsAt,
    int? capacity,
    String? photoMimeType,
    _idt.ByteData? photoBytes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Event',
      if (id != null) 'id': id,
      'organiserId': organiserId,
      'title': title,
      'description': description,
      'venueZone': venueZone,
      'startsAt': startsAt.toJson(),
      'endsAt': endsAt.toJson(),
      'capacity': capacity,
      if (photoMimeType != null) 'photoMimeType': photoMimeType,
      if (photoBytes != null) 'photoBytes': photoBytes?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Event',
      if (id != null) 'id': id,
      'organiserId': organiserId,
      'title': title,
      'description': description,
      'venueZone': venueZone,
      'startsAt': startsAt.toJson(),
      'endsAt': endsAt.toJson(),
      'capacity': capacity,
      if (photoMimeType != null) 'photoMimeType': photoMimeType,
      if (photoBytes != null) 'photoBytes': photoBytes?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventImpl extends Event {
  _EventImpl({
    int? id,
    required String organiserId,
    required String title,
    required String description,
    required String venueZone,
    required DateTime startsAt,
    required DateTime endsAt,
    required int capacity,
    String? photoMimeType,
    _idt.ByteData? photoBytes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         organiserId: organiserId,
         title: title,
         description: description,
         venueZone: venueZone,
         startsAt: startsAt,
         endsAt: endsAt,
         capacity: capacity,
         photoMimeType: photoMimeType,
         photoBytes: photoBytes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Event]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Event copyWith({
    Object? id = _Undefined,
    String? organiserId,
    String? title,
    String? description,
    String? venueZone,
    DateTime? startsAt,
    DateTime? endsAt,
    int? capacity,
    Object? photoMimeType = _Undefined,
    Object? photoBytes = _Undefined,
    DateTime? createdAt,
  }) {
    return Event(
      id: id is int? ? id : this.id,
      organiserId: organiserId ?? this.organiserId,
      title: title ?? this.title,
      description: description ?? this.description,
      venueZone: venueZone ?? this.venueZone,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      capacity: capacity ?? this.capacity,
      photoMimeType: photoMimeType is String?
          ? photoMimeType
          : this.photoMimeType,
      photoBytes: photoBytes is _idt.ByteData?
          ? photoBytes
          : this.photoBytes?.clone(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
