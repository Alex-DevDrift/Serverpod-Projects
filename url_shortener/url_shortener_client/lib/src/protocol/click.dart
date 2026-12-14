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

abstract class Click
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Click._({
    this.id,
    required this.linkId,
    required this.clickedAt,
  });

  factory Click({
    int? id,
    required int linkId,
    required DateTime clickedAt,
  }) = _ClickImpl;

  factory Click.fromJson(Map<String, dynamic> jsonSerialization) {
    return Click(
      id: jsonSerialization['id'] as int?,
      linkId: jsonSerialization['linkId'] as int,
      clickedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['clickedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int linkId;

  DateTime clickedAt;

  /// Returns a shallow copy of this [Click]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Click copyWith({
    int? id,
    int? linkId,
    DateTime? clickedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Click',
      if (id != null) 'id': id,
      'linkId': linkId,
      'clickedAt': clickedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Click',
      if (id != null) 'id': id,
      'linkId': linkId,
      'clickedAt': clickedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClickImpl extends Click {
  _ClickImpl({
    int? id,
    required int linkId,
    required DateTime clickedAt,
  }) : super._(
         id: id,
         linkId: linkId,
         clickedAt: clickedAt,
       );

  /// Returns a shallow copy of this [Click]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Click copyWith({
    Object? id = _Undefined,
    int? linkId,
    DateTime? clickedAt,
  }) {
    return Click(
      id: id is int? ? id : this.id,
      linkId: linkId ?? this.linkId,
      clickedAt: clickedAt ?? this.clickedAt,
    );
  }
}
