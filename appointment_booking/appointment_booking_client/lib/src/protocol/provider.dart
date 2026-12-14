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

abstract class Provider
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Provider._({
    this.id,
    required this.userId,
    required this.displayName,
    required this.specialty,
    required this.locationZone,
    required this.createdAt,
  });

  factory Provider({
    int? id,
    required String userId,
    required String displayName,
    required String specialty,
    required String locationZone,
    required DateTime createdAt,
  }) = _ProviderImpl;

  factory Provider.fromJson(Map<String, dynamic> jsonSerialization) {
    return Provider(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      specialty: jsonSerialization['specialty'] as String,
      locationZone: jsonSerialization['locationZone'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userId;

  String displayName;

  String specialty;

  String locationZone;

  DateTime createdAt;

  /// Returns a shallow copy of this [Provider]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Provider copyWith({
    int? id,
    String? userId,
    String? displayName,
    String? specialty,
    String? locationZone,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Provider',
      if (id != null) 'id': id,
      'userId': userId,
      'displayName': displayName,
      'specialty': specialty,
      'locationZone': locationZone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Provider',
      if (id != null) 'id': id,
      'userId': userId,
      'displayName': displayName,
      'specialty': specialty,
      'locationZone': locationZone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProviderImpl extends Provider {
  _ProviderImpl({
    int? id,
    required String userId,
    required String displayName,
    required String specialty,
    required String locationZone,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         displayName: displayName,
         specialty: specialty,
         locationZone: locationZone,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Provider]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Provider copyWith({
    Object? id = _Undefined,
    String? userId,
    String? displayName,
    String? specialty,
    String? locationZone,
    DateTime? createdAt,
  }) {
    return Provider(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      specialty: specialty ?? this.specialty,
      locationZone: locationZone ?? this.locationZone,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
