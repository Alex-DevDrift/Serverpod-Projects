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
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:serverpod/serverpod.dart' as _is;

abstract class ListingPhoto
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      bytes: _is.ByteDataJsonExtension.fromJson(jsonSerialization['bytes']),
      sortOrder: jsonSerialization['sortOrder'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ListingPhotoTable();

  static const db = ListingPhotoRepository._();

  @override
  int? id;

  int listingId;

  String mimeType;

  int sizeBytes;

  _idt.ByteData bytes;

  int sortOrder;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ListingPhoto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ListingPhotoInclude include() {
    return ListingPhotoInclude._();
  }

  static ListingPhotoIncludeList includeList({
    _is.WhereExpressionBuilder<ListingPhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ListingPhotoTable>? orderBy,
    _is.OrderByListBuilder<ListingPhotoTable>? orderByList,
    ListingPhotoInclude? include,
  }) {
    return ListingPhotoIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ListingPhoto.t),
      orderByList: orderByList?.call(ListingPhoto.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ListingPhotoUpdateTable extends _is.UpdateTable<ListingPhotoTable> {
  ListingPhotoUpdateTable(super.table);

  _is.ColumnValue<int, int> listingId(int value) => _is.ColumnValue(
    table.listingId,
    value,
  );

  _is.ColumnValue<String, String> mimeType(String value) => _is.ColumnValue(
    table.mimeType,
    value,
  );

  _is.ColumnValue<int, int> sizeBytes(int value) => _is.ColumnValue(
    table.sizeBytes,
    value,
  );

  _is.ColumnValue<_idt.ByteData, _idt.ByteData> bytes(_idt.ByteData value) =>
      _is.ColumnValue(
        table.bytes,
        value,
      );

  _is.ColumnValue<int, int> sortOrder(int value) => _is.ColumnValue(
    table.sortOrder,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ListingPhotoTable extends _is.Table<int?> {
  ListingPhotoTable({super.tableRelation}) : super(tableName: 'listing_photo') {
    updateTable = ListingPhotoUpdateTable(this);
    listingId = _is.ColumnInt(
      'listingId',
      this,
    );
    mimeType = _is.ColumnString(
      'mimeType',
      this,
    );
    sizeBytes = _is.ColumnInt(
      'sizeBytes',
      this,
    );
    bytes = _is.ColumnByteData(
      'bytes',
      this,
    );
    sortOrder = _is.ColumnInt(
      'sortOrder',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ListingPhotoUpdateTable updateTable;

  late final _is.ColumnInt listingId;

  late final _is.ColumnString mimeType;

  late final _is.ColumnInt sizeBytes;

  late final _is.ColumnByteData bytes;

  late final _is.ColumnInt sortOrder;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    listingId,
    mimeType,
    sizeBytes,
    bytes,
    sortOrder,
    createdAt,
  ];
}

class ListingPhotoInclude extends _is.IncludeObject {
  ListingPhotoInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ListingPhoto.t;
}

class ListingPhotoIncludeList extends _is.IncludeList {
  ListingPhotoIncludeList._({
    _is.WhereExpressionBuilder<ListingPhotoTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ListingPhoto.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ListingPhoto.t;
}

class ListingPhotoRepository {
  const ListingPhotoRepository._();

  /// Returns a list of [ListingPhoto]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ListingPhoto>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ListingPhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ListingPhotoTable>? orderBy,
    _is.OrderByListBuilder<ListingPhotoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ListingPhoto>(
      where: where?.call(ListingPhoto.t),
      orderBy: orderBy?.call(ListingPhoto.t),
      orderByList: orderByList?.call(ListingPhoto.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ListingPhoto]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ListingPhoto.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ListingPhoto>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ListingPhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ListingPhotoTable>? orderBy,
    _is.OrderByListBuilder<ListingPhotoTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ListingPhoto>(
      where: where?.call(ListingPhoto.t),
      orderBy: orderBy?.call(ListingPhoto.t),
      orderByList: orderByList?.call(ListingPhoto.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ListingPhoto] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ListingPhoto?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ListingPhotoTable>? where,
    int? offset,
    _is.OrderByBuilder<ListingPhotoTable>? orderBy,
    _is.OrderByListBuilder<ListingPhotoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ListingPhoto>(
      where: where?.call(ListingPhoto.t),
      orderBy: orderBy?.call(ListingPhoto.t),
      orderByList: orderByList?.call(ListingPhoto.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ListingPhoto] by its [id] or null if no such row exists.
  Future<ListingPhoto?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ListingPhoto>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ListingPhoto]s in the list and returns the inserted rows.
  ///
  /// The returned [ListingPhoto]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ListingPhoto>> insert(
    _is.DatabaseSession session,
    List<ListingPhoto> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ListingPhoto>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ListingPhoto] and returns the inserted row.
  ///
  /// The returned [ListingPhoto] will have its `id` field set.
  Future<ListingPhoto> insertRow(
    _is.DatabaseSession session,
    ListingPhoto row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ListingPhoto>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ListingPhoto]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ListingPhoto]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ListingPhoto>> upsert(
    _is.DatabaseSession session,
    List<ListingPhoto> rows, {
    required _is.ColumnSelections<ListingPhotoTable> conflictColumns,
    _is.ColumnSelections<ListingPhotoTable>? updateColumns,
    _is.WhereExpressionBuilder<ListingPhotoTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ListingPhoto>(
      rows,
      conflictColumns: conflictColumns(ListingPhoto.t),
      updateColumns: updateColumns?.call(ListingPhoto.t),
      updateWhere: updateWhere?.call(ListingPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ListingPhoto] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ListingPhoto] will have its `id` field set.
  Future<ListingPhoto?> upsertRow(
    _is.DatabaseSession session,
    ListingPhoto row, {
    required _is.ColumnSelections<ListingPhotoTable> conflictColumns,
    _is.ColumnSelections<ListingPhotoTable>? updateColumns,
    _is.WhereExpressionBuilder<ListingPhotoTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ListingPhoto>(
      row,
      conflictColumns: conflictColumns(ListingPhoto.t),
      updateColumns: updateColumns?.call(ListingPhoto.t),
      updateWhere: updateWhere?.call(ListingPhoto.t),
      transaction: transaction,
    );
  }

  /// Updates all [ListingPhoto]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ListingPhoto>> update(
    _is.DatabaseSession session,
    List<ListingPhoto> rows, {
    _is.ColumnSelections<ListingPhotoTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ListingPhoto>(
      rows,
      columns: columns?.call(ListingPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ListingPhoto]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ListingPhoto> updateRow(
    _is.DatabaseSession session,
    ListingPhoto row, {
    _is.ColumnSelections<ListingPhotoTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ListingPhoto>(
      row,
      columns: columns?.call(ListingPhoto.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ListingPhoto] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ListingPhoto?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ListingPhotoUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ListingPhoto>(
      id,
      columnValues: columnValues(ListingPhoto.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ListingPhoto]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ListingPhoto>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ListingPhotoUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ListingPhotoTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ListingPhotoTable>? orderBy,
    _is.OrderByListBuilder<ListingPhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ListingPhoto>(
      columnValues: columnValues(ListingPhoto.t.updateTable),
      where: where(ListingPhoto.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ListingPhoto.t),
      orderByList: orderByList?.call(ListingPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ListingPhoto]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ListingPhoto>> delete(
    _is.DatabaseSession session,
    List<ListingPhoto> rows, {
    _is.OrderByBuilder<ListingPhotoTable>? orderBy,
    _is.OrderByListBuilder<ListingPhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ListingPhoto>(
      rows,
      orderBy: orderBy?.call(ListingPhoto.t),
      orderByList: orderByList?.call(ListingPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ListingPhoto].
  Future<ListingPhoto> deleteRow(
    _is.DatabaseSession session,
    ListingPhoto row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ListingPhoto>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ListingPhoto>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ListingPhotoTable> where,
    _is.OrderByBuilder<ListingPhotoTable>? orderBy,
    _is.OrderByListBuilder<ListingPhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ListingPhoto>(
      where: where(ListingPhoto.t),
      orderBy: orderBy?.call(ListingPhoto.t),
      orderByList: orderByList?.call(ListingPhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ListingPhotoTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ListingPhoto>(
      where: where?.call(ListingPhoto.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ListingPhoto] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ListingPhotoTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ListingPhoto>(
      where: where(ListingPhoto.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
