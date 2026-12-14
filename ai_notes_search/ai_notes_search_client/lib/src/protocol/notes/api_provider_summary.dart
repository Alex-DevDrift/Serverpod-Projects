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

abstract class ApiProviderSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ApiProviderSummary._({
    this.id,
    required this.providerName,
    required this.mode,
    required this.baseUrl,
    required this.modelName,
    required this.hasApiKey,
    required this.maskedApiKey,
    required this.isActive,
    required this.updatedAt,
  });

  factory ApiProviderSummary({
    int? id,
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required bool hasApiKey,
    required String maskedApiKey,
    required bool isActive,
    required DateTime updatedAt,
  }) = _ApiProviderSummaryImpl;

  factory ApiProviderSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return ApiProviderSummary(
      id: jsonSerialization['id'] as int?,
      providerName: jsonSerialization['providerName'] as String,
      mode: jsonSerialization['mode'] as String,
      baseUrl: jsonSerialization['baseUrl'] as String,
      modelName: jsonSerialization['modelName'] as String,
      hasApiKey: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasApiKey'],
      ),
      maskedApiKey: jsonSerialization['maskedApiKey'] as String,
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int? id;

  String providerName;

  String mode;

  String baseUrl;

  String modelName;

  bool hasApiKey;

  String maskedApiKey;

  bool isActive;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ApiProviderSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ApiProviderSummary copyWith({
    int? id,
    String? providerName,
    String? mode,
    String? baseUrl,
    String? modelName,
    bool? hasApiKey,
    String? maskedApiKey,
    bool? isActive,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ApiProviderSummary',
      if (id != null) 'id': id,
      'providerName': providerName,
      'mode': mode,
      'baseUrl': baseUrl,
      'modelName': modelName,
      'hasApiKey': hasApiKey,
      'maskedApiKey': maskedApiKey,
      'isActive': isActive,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ApiProviderSummary',
      if (id != null) 'id': id,
      'providerName': providerName,
      'mode': mode,
      'baseUrl': baseUrl,
      'modelName': modelName,
      'hasApiKey': hasApiKey,
      'maskedApiKey': maskedApiKey,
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

class _ApiProviderSummaryImpl extends ApiProviderSummary {
  _ApiProviderSummaryImpl({
    int? id,
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required bool hasApiKey,
    required String maskedApiKey,
    required bool isActive,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         providerName: providerName,
         mode: mode,
         baseUrl: baseUrl,
         modelName: modelName,
         hasApiKey: hasApiKey,
         maskedApiKey: maskedApiKey,
         isActive: isActive,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ApiProviderSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ApiProviderSummary copyWith({
    Object? id = _Undefined,
    String? providerName,
    String? mode,
    String? baseUrl,
    String? modelName,
    bool? hasApiKey,
    String? maskedApiKey,
    bool? isActive,
    DateTime? updatedAt,
  }) {
    return ApiProviderSummary(
      id: id is int? ? id : this.id,
      providerName: providerName ?? this.providerName,
      mode: mode ?? this.mode,
      baseUrl: baseUrl ?? this.baseUrl,
      modelName: modelName ?? this.modelName,
      hasApiKey: hasApiKey ?? this.hasApiKey,
      maskedApiKey: maskedApiKey ?? this.maskedApiKey,
      isActive: isActive ?? this.isActive,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
