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

abstract class ApiProviderConfig
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ApiProviderConfig._({
    this.id,
    required this.ownerId,
    required this.providerName,
    required this.mode,
    required this.baseUrl,
    required this.modelName,
    required this.apiKey,
    required this.isActive,
    required this.updatedAt,
  });

  factory ApiProviderConfig({
    int? id,
    required _isc.UuidValue ownerId,
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required String apiKey,
    required bool isActive,
    required DateTime updatedAt,
  }) = _ApiProviderConfigImpl;

  factory ApiProviderConfig.fromJson(Map<String, dynamic> jsonSerialization) {
    return ApiProviderConfig(
      id: jsonSerialization['id'] as int?,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      providerName: jsonSerialization['providerName'] as String,
      mode: jsonSerialization['mode'] as String,
      baseUrl: jsonSerialization['baseUrl'] as String,
      modelName: jsonSerialization['modelName'] as String,
      apiKey: jsonSerialization['apiKey'] as String,
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue ownerId;

  String providerName;

  String mode;

  String baseUrl;

  String modelName;

  String apiKey;

  bool isActive;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ApiProviderConfig]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ApiProviderConfig copyWith({
    int? id,
    _isc.UuidValue? ownerId,
    String? providerName,
    String? mode,
    String? baseUrl,
    String? modelName,
    String? apiKey,
    bool? isActive,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ApiProviderConfig',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'providerName': providerName,
      'mode': mode,
      'baseUrl': baseUrl,
      'modelName': modelName,
      'apiKey': apiKey,
      'isActive': isActive,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ApiProviderConfig',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'providerName': providerName,
      'mode': mode,
      'baseUrl': baseUrl,
      'modelName': modelName,
      'apiKey': apiKey,
      'isActive': isActive,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ApiProviderConfigImpl extends ApiProviderConfig {
  _ApiProviderConfigImpl({
    int? id,
    required _isc.UuidValue ownerId,
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required String apiKey,
    required bool isActive,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         providerName: providerName,
         mode: mode,
         baseUrl: baseUrl,
         modelName: modelName,
         apiKey: apiKey,
         isActive: isActive,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ApiProviderConfig]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ApiProviderConfig copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerId,
    String? providerName,
    String? mode,
    String? baseUrl,
    String? modelName,
    String? apiKey,
    bool? isActive,
    DateTime? updatedAt,
  }) {
    return ApiProviderConfig(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      providerName: providerName ?? this.providerName,
      mode: mode ?? this.mode,
      baseUrl: baseUrl ?? this.baseUrl,
      modelName: modelName ?? this.modelName,
      apiKey: apiKey ?? this.apiKey,
      isActive: isActive ?? this.isActive,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
