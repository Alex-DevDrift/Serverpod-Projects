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

abstract class ListingPhoto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ListingPhoto._({
    this.id,
    required this.listingId,
    required this.mimeType,
    required this.sizeBytes,
    required this.bytes,
    required this.sortOrder,
    required this.createdAt,
  });

  factory ListingPhoto({
    int? id,
    required int listingId,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required int sortOrder,
    required DateTime createdAt,
  }) = _ListingPhotoImpl;

  factory ListingPhoto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ListingPhoto(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      bytes: _isc.ByteDataJsonExtension.fromJson(jsonSerialization['bytes']),
      sortOrder: jsonSerialization['sortOrder'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int listingId;

  String mimeType;

  int sizeBytes;

  _idt.ByteData bytes;

  int sortOrder;

  DateTime createdAt;

  /// Returns a shallow copy of this [ListingPhoto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ListingPhoto copyWith({
    int? id,
    int? listingId,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    int? sortOrder,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ListingPhoto',
      if (id != null) 'id': id,
      'listingId': listingId,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'bytes': bytes.toJson(),
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ListingPhoto',
      if (id != null) 'id': id,
      'listingId': listingId,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'bytes': bytes.toJson(),
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ListingPhotoImpl extends ListingPhoto {
  _ListingPhotoImpl({
    int? id,
    required int listingId,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required int sortOrder,
    required DateTime createdAt,
  }) : super._(
         id: id,
         listingId: listingId,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         bytes: bytes,
         sortOrder: sortOrder,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ListingPhoto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ListingPhoto copyWith({
    Object? id = _Undefined,
    int? listingId,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    int? sortOrder,
    DateTime? createdAt,
  }) {
    return ListingPhoto(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      bytes: bytes ?? this.bytes.clone(),
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
