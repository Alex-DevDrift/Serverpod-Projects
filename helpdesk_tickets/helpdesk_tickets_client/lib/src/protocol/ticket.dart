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

abstract class Ticket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Ticket._({
    this.id,
    required this.requesterId,
    this.assigneeId,
    required this.category,
    required this.priority,
    required this.title,
    required this.description,
    required this.status,
    this.photoMimeType,
    this.photoBytes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Ticket({
    int? id,
    required String requesterId,
    String? assigneeId,
    required String category,
    required String priority,
    required String title,
    required String description,
    required String status,
    String? photoMimeType,
    _idt.ByteData? photoBytes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TicketImpl;

  factory Ticket.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ticket(
      id: jsonSerialization['id'] as int?,
      requesterId: jsonSerialization['requesterId'] as String,
      assigneeId: jsonSerialization['assigneeId'] as String?,
      category: jsonSerialization['category'] as String,
      priority: jsonSerialization['priority'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      status: jsonSerialization['status'] as String,
      photoMimeType: jsonSerialization['photoMimeType'] as String?,
      photoBytes: jsonSerialization['photoBytes'] == null
          ? null
          : _isc.ByteDataJsonExtension.fromJson(
              jsonSerialization['photoBytes'],
            ),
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

  String requesterId;

  String? assigneeId;

  String category;

  String priority;

  String title;

  String description;

  String status;

  String? photoMimeType;

  _idt.ByteData? photoBytes;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Ticket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Ticket copyWith({
    int? id,
    String? requesterId,
    String? assigneeId,
    String? category,
    String? priority,
    String? title,
    String? description,
    String? status,
    String? photoMimeType,
    _idt.ByteData? photoBytes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ticket',
      if (id != null) 'id': id,
      'requesterId': requesterId,
      if (assigneeId != null) 'assigneeId': assigneeId,
      'category': category,
      'priority': priority,
      'title': title,
      'description': description,
      'status': status,
      if (photoMimeType != null) 'photoMimeType': photoMimeType,
      if (photoBytes != null) 'photoBytes': photoBytes?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ticket',
      if (id != null) 'id': id,
      'requesterId': requesterId,
      if (assigneeId != null) 'assigneeId': assigneeId,
      'category': category,
      'priority': priority,
      'title': title,
      'description': description,
      'status': status,
      if (photoMimeType != null) 'photoMimeType': photoMimeType,
      if (photoBytes != null) 'photoBytes': photoBytes?.toJson(),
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

class _TicketImpl extends Ticket {
  _TicketImpl({
    int? id,
    required String requesterId,
    String? assigneeId,
    required String category,
    required String priority,
    required String title,
    required String description,
    required String status,
    String? photoMimeType,
    _idt.ByteData? photoBytes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         requesterId: requesterId,
         assigneeId: assigneeId,
         category: category,
         priority: priority,
         title: title,
         description: description,
         status: status,
         photoMimeType: photoMimeType,
         photoBytes: photoBytes,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Ticket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Ticket copyWith({
    Object? id = _Undefined,
    String? requesterId,
    Object? assigneeId = _Undefined,
    String? category,
    String? priority,
    String? title,
    String? description,
    String? status,
    Object? photoMimeType = _Undefined,
    Object? photoBytes = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Ticket(
      id: id is int? ? id : this.id,
      requesterId: requesterId ?? this.requesterId,
      assigneeId: assigneeId is String? ? assigneeId : this.assigneeId,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      photoMimeType: photoMimeType is String?
          ? photoMimeType
          : this.photoMimeType,
      photoBytes: photoBytes is _idt.ByteData?
          ? photoBytes
          : this.photoBytes?.clone(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
