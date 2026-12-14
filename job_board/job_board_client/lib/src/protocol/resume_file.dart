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

abstract class ResumeFile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResumeFile._({
    this.id,
    required this.applicationId,
    required this.candidateId,
    required this.employerId,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.bytes,
    required this.createdAt,
  });

  factory ResumeFile({
    int? id,
    required int applicationId,
    required String candidateId,
    required String employerId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required DateTime createdAt,
  }) = _ResumeFileImpl;

  factory ResumeFile.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResumeFile(
      id: jsonSerialization['id'] as int?,
      applicationId: jsonSerialization['applicationId'] as int,
      candidateId: jsonSerialization['candidateId'] as String,
      employerId: jsonSerialization['employerId'] as String,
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

  int applicationId;

  String candidateId;

  String employerId;

  String fileName;

  String mimeType;

  int sizeBytes;

  _idt.ByteData bytes;

  DateTime createdAt;

  /// Returns a shallow copy of this [ResumeFile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResumeFile copyWith({
    int? id,
    int? applicationId,
    String? candidateId,
    String? employerId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResumeFile',
      if (id != null) 'id': id,
      'applicationId': applicationId,
      'candidateId': candidateId,
      'employerId': employerId,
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
      '__className__': 'ResumeFile',
      if (id != null) 'id': id,
      'applicationId': applicationId,
      'candidateId': candidateId,
      'employerId': employerId,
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

class _ResumeFileImpl extends ResumeFile {
  _ResumeFileImpl({
    int? id,
    required int applicationId,
    required String candidateId,
    required String employerId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         applicationId: applicationId,
         candidateId: candidateId,
         employerId: employerId,
         fileName: fileName,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         bytes: bytes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ResumeFile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResumeFile copyWith({
    Object? id = _Undefined,
    int? applicationId,
    String? candidateId,
    String? employerId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    DateTime? createdAt,
  }) {
    return ResumeFile(
      id: id is int? ? id : this.id,
      applicationId: applicationId ?? this.applicationId,
      candidateId: candidateId ?? this.candidateId,
      employerId: employerId ?? this.employerId,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      bytes: bytes ?? this.bytes.clone(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
