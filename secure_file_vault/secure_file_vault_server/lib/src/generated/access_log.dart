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
import 'package:serverpod/serverpod.dart' as _is;

abstract class AccessLog
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AccessLog._({
    this.id,
    required this.fileId,
    required this.shareLinkId,
    required this.accessorLabel,
    required this.accessedAt,
  });

  factory AccessLog({
    int? id,
    required int fileId,
    required int shareLinkId,
    required String accessorLabel,
    required DateTime accessedAt,
  }) = _AccessLogImpl;

  factory AccessLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AccessLog(
      id: jsonSerialization['id'] as int?,
      fileId: jsonSerialization['fileId'] as int,
      shareLinkId: jsonSerialization['shareLinkId'] as int,
      accessorLabel: jsonSerialization['accessorLabel'] as String,
      accessedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['accessedAt'],
      ),
    );
  }

  static final t = AccessLogTable();

  static const db = AccessLogRepository._();

  @override
  int? id;

  int fileId;

  int shareLinkId;

  String accessorLabel;

  DateTime accessedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AccessLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AccessLog copyWith({
    int? id,
    int? fileId,
    int? shareLinkId,
    String? accessorLabel,
    DateTime? accessedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AccessLog',
      if (id != null) 'id': id,
      'fileId': fileId,
      'shareLinkId': shareLinkId,
      'accessorLabel': accessorLabel,
      'accessedAt': accessedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AccessLog',
      if (id != null) 'id': id,
      'fileId': fileId,
      'shareLinkId': shareLinkId,
      'accessorLabel': accessorLabel,
      'accessedAt': accessedAt.toJson(),
    };
  }

  static AccessLogInclude include() {
    return AccessLogInclude._();
  }

  static AccessLogIncludeList includeList({
    _is.WhereExpressionBuilder<AccessLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AccessLogTable>? orderBy,
    _is.OrderByListBuilder<AccessLogTable>? orderByList,
    AccessLogInclude? include,
  }) {
    return AccessLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AccessLog.t),
      orderByList: orderByList?.call(AccessLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AccessLogImpl extends AccessLog {
  _AccessLogImpl({
    int? id,
    required int fileId,
    required int shareLinkId,
    required String accessorLabel,
    required DateTime accessedAt,
  }) : super._(
         id: id,
         fileId: fileId,
         shareLinkId: shareLinkId,
         accessorLabel: accessorLabel,
         accessedAt: accessedAt,
       );

  /// Returns a shallow copy of this [AccessLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AccessLog copyWith({
    Object? id = _Undefined,
    int? fileId,
    int? shareLinkId,
    String? accessorLabel,
    DateTime? accessedAt,
  }) {
    return AccessLog(
      id: id is int? ? id : this.id,
      fileId: fileId ?? this.fileId,
      shareLinkId: shareLinkId ?? this.shareLinkId,
      accessorLabel: accessorLabel ?? this.accessorLabel,
      accessedAt: accessedAt ?? this.accessedAt,
    );
  }
}

class AccessLogUpdateTable extends _is.UpdateTable<AccessLogTable> {
  AccessLogUpdateTable(super.table);

  _is.ColumnValue<int, int> fileId(int value) => _is.ColumnValue(
    table.fileId,
    value,
  );

  _is.ColumnValue<int, int> shareLinkId(int value) => _is.ColumnValue(
    table.shareLinkId,
    value,
  );

  _is.ColumnValue<String, String> accessorLabel(String value) =>
      _is.ColumnValue(
        table.accessorLabel,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> accessedAt(DateTime value) =>
      _is.ColumnValue(
        table.accessedAt,
        value,
      );
}

class AccessLogTable extends _is.Table<int?> {
  AccessLogTable({super.tableRelation}) : super(tableName: 'access_log') {
    updateTable = AccessLogUpdateTable(this);
    fileId = _is.ColumnInt(
      'fileId',
      this,
    );
    shareLinkId = _is.ColumnInt(
      'shareLinkId',
      this,
    );
    accessorLabel = _is.ColumnString(
      'accessorLabel',
      this,
    );
    accessedAt = _is.ColumnDateTime(
      'accessedAt',
      this,
    );
  }

  late final AccessLogUpdateTable updateTable;

  late final _is.ColumnInt fileId;

  late final _is.ColumnInt shareLinkId;

  late final _is.ColumnString accessorLabel;

  late final _is.ColumnDateTime accessedAt;

  @override
  List<_is.Column> get columns => [
    id,
    fileId,
    shareLinkId,
    accessorLabel,
    accessedAt,
  ];
}

class AccessLogInclude extends _is.IncludeObject {
  AccessLogInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AccessLog.t;
}

class AccessLogIncludeList extends _is.IncludeList {
  AccessLogIncludeList._({
    _is.WhereExpressionBuilder<AccessLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AccessLog.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AccessLog.t;
}

class AccessLogRepository {
  const AccessLogRepository._();

  /// Returns a list of [AccessLog]s matching the given query parameters.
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
  Future<List<AccessLog>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AccessLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AccessLogTable>? orderBy,
    _is.OrderByListBuilder<AccessLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AccessLog>(
      where: where?.call(AccessLog.t),
      orderBy: orderBy?.call(AccessLog.t),
      orderByList: orderByList?.call(AccessLog.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AccessLog]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AccessLog.t`.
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
  _ida.Stream<List<AccessLog>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AccessLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AccessLogTable>? orderBy,
    _is.OrderByListBuilder<AccessLogTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AccessLog>(
      where: where?.call(AccessLog.t),
      orderBy: orderBy?.call(AccessLog.t),
      orderByList: orderByList?.call(AccessLog.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AccessLog] matching the given query parameters.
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
  Future<AccessLog?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AccessLogTable>? where,
    int? offset,
    _is.OrderByBuilder<AccessLogTable>? orderBy,
    _is.OrderByListBuilder<AccessLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AccessLog>(
      where: where?.call(AccessLog.t),
      orderBy: orderBy?.call(AccessLog.t),
      orderByList: orderByList?.call(AccessLog.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AccessLog] by its [id] or null if no such row exists.
  Future<AccessLog?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AccessLog>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AccessLog]s in the list and returns the inserted rows.
  ///
  /// The returned [AccessLog]s will have their `id` fields set.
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
  Future<List<AccessLog>> insert(
    _is.DatabaseSession session,
    List<AccessLog> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AccessLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AccessLog] and returns the inserted row.
  ///
  /// The returned [AccessLog] will have its `id` field set.
  Future<AccessLog> insertRow(
    _is.DatabaseSession session,
    AccessLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AccessLog>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AccessLog]s in the list and returns the resulting rows.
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
  /// The returned [AccessLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AccessLog>> upsert(
    _is.DatabaseSession session,
    List<AccessLog> rows, {
    required _is.ColumnSelections<AccessLogTable> conflictColumns,
    _is.ColumnSelections<AccessLogTable>? updateColumns,
    _is.WhereExpressionBuilder<AccessLogTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AccessLog>(
      rows,
      conflictColumns: conflictColumns(AccessLog.t),
      updateColumns: updateColumns?.call(AccessLog.t),
      updateWhere: updateWhere?.call(AccessLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AccessLog] and returns the resulting row.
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
  /// The returned [AccessLog] will have its `id` field set.
  Future<AccessLog?> upsertRow(
    _is.DatabaseSession session,
    AccessLog row, {
    required _is.ColumnSelections<AccessLogTable> conflictColumns,
    _is.ColumnSelections<AccessLogTable>? updateColumns,
    _is.WhereExpressionBuilder<AccessLogTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AccessLog>(
      row,
      conflictColumns: conflictColumns(AccessLog.t),
      updateColumns: updateColumns?.call(AccessLog.t),
      updateWhere: updateWhere?.call(AccessLog.t),
      transaction: transaction,
    );
  }

  /// Updates all [AccessLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AccessLog>> update(
    _is.DatabaseSession session,
    List<AccessLog> rows, {
    _is.ColumnSelections<AccessLogTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AccessLog>(
      rows,
      columns: columns?.call(AccessLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AccessLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AccessLog> updateRow(
    _is.DatabaseSession session,
    AccessLog row, {
    _is.ColumnSelections<AccessLogTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AccessLog>(
      row,
      columns: columns?.call(AccessLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AccessLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AccessLog?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AccessLogUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AccessLog>(
      id,
      columnValues: columnValues(AccessLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AccessLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AccessLog>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AccessLogUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AccessLogTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AccessLogTable>? orderBy,
    _is.OrderByListBuilder<AccessLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AccessLog>(
      columnValues: columnValues(AccessLog.t.updateTable),
      where: where(AccessLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AccessLog.t),
      orderByList: orderByList?.call(AccessLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AccessLog]s in the list and returns the deleted rows.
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
  Future<List<AccessLog>> delete(
    _is.DatabaseSession session,
    List<AccessLog> rows, {
    _is.OrderByBuilder<AccessLogTable>? orderBy,
    _is.OrderByListBuilder<AccessLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AccessLog>(
      rows,
      orderBy: orderBy?.call(AccessLog.t),
      orderByList: orderByList?.call(AccessLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AccessLog].
  Future<AccessLog> deleteRow(
    _is.DatabaseSession session,
    AccessLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AccessLog>(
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
  Future<List<AccessLog>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AccessLogTable> where,
    _is.OrderByBuilder<AccessLogTable>? orderBy,
    _is.OrderByListBuilder<AccessLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AccessLog>(
      where: where(AccessLog.t),
      orderBy: orderBy?.call(AccessLog.t),
      orderByList: orderByList?.call(AccessLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AccessLogTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AccessLog>(
      where: where?.call(AccessLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AccessLog] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AccessLogTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AccessLog>(
      where: where(AccessLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
