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

abstract class BoardColumn
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BoardColumn._({
    this.id,
    required this.boardId,
    required this.title,
    required this.sortOrder,
  });

  factory BoardColumn({
    int? id,
    required int boardId,
    required String title,
    required int sortOrder,
  }) = _BoardColumnImpl;

  factory BoardColumn.fromJson(Map<String, dynamic> jsonSerialization) {
    return BoardColumn(
      id: jsonSerialization['id'] as int?,
      boardId: jsonSerialization['boardId'] as int,
      title: jsonSerialization['title'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int boardId;

  String title;

  int sortOrder;

  /// Returns a shallow copy of this [BoardColumn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BoardColumn copyWith({
    int? id,
    int? boardId,
    String? title,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BoardColumn',
      if (id != null) 'id': id,
      'boardId': boardId,
      'title': title,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BoardColumn',
      if (id != null) 'id': id,
      'boardId': boardId,
      'title': title,
      'sortOrder': sortOrder,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BoardColumnImpl extends BoardColumn {
  _BoardColumnImpl({
    int? id,
    required int boardId,
    required String title,
    required int sortOrder,
  }) : super._(
         id: id,
         boardId: boardId,
         title: title,
         sortOrder: sortOrder,
       );

  /// Returns a shallow copy of this [BoardColumn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BoardColumn copyWith({
    Object? id = _Undefined,
    int? boardId,
    String? title,
    int? sortOrder,
  }) {
    return BoardColumn(
      id: id is int? ? id : this.id,
      boardId: boardId ?? this.boardId,
      title: title ?? this.title,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
