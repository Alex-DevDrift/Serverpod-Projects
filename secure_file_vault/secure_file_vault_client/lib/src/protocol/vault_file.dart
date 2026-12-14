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

abstract class VaultFile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VaultFile._({
    this.id,
    required this.ownerId,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.bytes,
    required this.createdAt,
  });

  factory VaultFile({
    int? id,
    required String ownerId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required DateTime createdAt,
  }) = _VaultFileImpl;

  factory VaultFile.fromJson(Map<String, dynamic> jsonSerialization) {
    return VaultFile(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as String,
      fileName: jsonSerialization['fileName'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      bytes: _isc.ByteDataJsonExtension.fromJson(jsonSerialization['bytes']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String ownerId;

  String fileName;

  String mimeType;

  int sizeBytes;

  _idt.ByteData bytes;

  DateTime createdAt;

  /// Returns a shallow copy of this [VaultFile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VaultFile copyWith({
    int? id,
    String? ownerId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VaultFile',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'bytes': bytes.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VaultFile',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'bytes': bytes.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VaultFileImpl extends VaultFile {
  _VaultFileImpl({
    int? id,
    required String ownerId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         fileName: fileName,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         bytes: bytes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [VaultFile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VaultFile copyWith({
    Object? id = _Undefined,
    String? ownerId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    DateTime? createdAt,
  }) {
    return VaultFile(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      bytes: bytes ?? this.bytes.clone(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
