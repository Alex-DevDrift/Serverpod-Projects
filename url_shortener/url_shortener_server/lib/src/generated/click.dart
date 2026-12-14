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

abstract class Click implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      clickedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['clickedAt'],
      ),
    );
  }

  static final t = ClickTable();

  static const db = ClickRepository._();

  @override
  int? id;

  int linkId;

  DateTime clickedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Click]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static ClickInclude include() {
    return ClickInclude._();
  }

  static ClickIncludeList includeList({
    _is.WhereExpressionBuilder<ClickTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClickTable>? orderBy,
    _is.OrderByListBuilder<ClickTable>? orderByList,
    ClickInclude? include,
  }) {
    return ClickIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Click.t),
      orderByList: orderByList?.call(Click.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class ClickUpdateTable extends _is.UpdateTable<ClickTable> {
  ClickUpdateTable(super.table);

  _is.ColumnValue<int, int> linkId(int value) => _is.ColumnValue(
    table.linkId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> clickedAt(DateTime value) =>
      _is.ColumnValue(
        table.clickedAt,
        value,
      );
}

class ClickTable extends _is.Table<int?> {
  ClickTable({super.tableRelation}) : super(tableName: 'click') {
    updateTable = ClickUpdateTable(this);
    linkId = _is.ColumnInt(
      'linkId',
      this,
    );
    clickedAt = _is.ColumnDateTime(
      'clickedAt',
      this,
    );
  }

  late final ClickUpdateTable updateTable;

  late final _is.ColumnInt linkId;

  late final _is.ColumnDateTime clickedAt;

  @override
  List<_is.Column> get columns => [
    id,
    linkId,
    clickedAt,
  ];
}

class ClickInclude extends _is.IncludeObject {
  ClickInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Click.t;
}

class ClickIncludeList extends _is.IncludeList {
  ClickIncludeList._({
    _is.WhereExpressionBuilder<ClickTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Click.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Click.t;
}

class ClickRepository {
  const ClickRepository._();

  /// Returns a list of [Click]s matching the given query parameters.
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
  Future<List<Click>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClickTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClickTable>? orderBy,
    _is.OrderByListBuilder<ClickTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Click>(
      where: where?.call(Click.t),
      orderBy: orderBy?.call(Click.t),
      orderByList: orderByList?.call(Click.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Click]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Click.t`.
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
  _ida.Stream<List<Click>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClickTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClickTable>? orderBy,
    _is.OrderByListBuilder<ClickTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Click>(
      where: where?.call(Click.t),
      orderBy: orderBy?.call(Click.t),
      orderByList: orderByList?.call(Click.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Click] matching the given query parameters.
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
  Future<Click?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClickTable>? where,
    int? offset,
    _is.OrderByBuilder<ClickTable>? orderBy,
    _is.OrderByListBuilder<ClickTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Click>(
      where: where?.call(Click.t),
      orderBy: orderBy?.call(Click.t),
      orderByList: orderByList?.call(Click.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Click] by its [id] or null if no such row exists.
  Future<Click?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Click>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Click]s in the list and returns the inserted rows.
  ///
  /// The returned [Click]s will have their `id` fields set.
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
  Future<List<Click>> insert(
    _is.DatabaseSession session,
    List<Click> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Click>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Click] and returns the inserted row.
  ///
  /// The returned [Click] will have its `id` field set.
  Future<Click> insertRow(
    _is.DatabaseSession session,
    Click row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Click>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Click]s in the list and returns the resulting rows.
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
  /// The returned [Click]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Click>> upsert(
    _is.DatabaseSession session,
    List<Click> rows, {
    required _is.ColumnSelections<ClickTable> conflictColumns,
    _is.ColumnSelections<ClickTable>? updateColumns,
    _is.WhereExpressionBuilder<ClickTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Click>(
      rows,
      conflictColumns: conflictColumns(Click.t),
      updateColumns: updateColumns?.call(Click.t),
      updateWhere: updateWhere?.call(Click.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Click] and returns the resulting row.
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
  /// The returned [Click] will have its `id` field set.
  Future<Click?> upsertRow(
    _is.DatabaseSession session,
    Click row, {
    required _is.ColumnSelections<ClickTable> conflictColumns,
    _is.ColumnSelections<ClickTable>? updateColumns,
    _is.WhereExpressionBuilder<ClickTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Click>(
      row,
      conflictColumns: conflictColumns(Click.t),
      updateColumns: updateColumns?.call(Click.t),
      updateWhere: updateWhere?.call(Click.t),
      transaction: transaction,
    );
  }

  /// Updates all [Click]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Click>> update(
    _is.DatabaseSession session,
    List<Click> rows, {
    _is.ColumnSelections<ClickTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Click>(
      rows,
      columns: columns?.call(Click.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Click]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Click> updateRow(
    _is.DatabaseSession session,
    Click row, {
    _is.ColumnSelections<ClickTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Click>(
      row,
      columns: columns?.call(Click.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Click] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Click?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ClickUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Click>(
      id,
      columnValues: columnValues(Click.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Click]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Click>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ClickUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ClickTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClickTable>? orderBy,
    _is.OrderByListBuilder<ClickTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Click>(
      columnValues: columnValues(Click.t.updateTable),
      where: where(Click.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Click.t),
      orderByList: orderByList?.call(Click.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Click]s in the list and returns the deleted rows.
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
  Future<List<Click>> delete(
    _is.DatabaseSession session,
    List<Click> rows, {
    _is.OrderByBuilder<ClickTable>? orderBy,
    _is.OrderByListBuilder<ClickTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Click>(
      rows,
      orderBy: orderBy?.call(Click.t),
      orderByList: orderByList?.call(Click.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Click].
  Future<Click> deleteRow(
    _is.DatabaseSession session,
    Click row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Click>(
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
  Future<List<Click>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClickTable> where,
    _is.OrderByBuilder<ClickTable>? orderBy,
    _is.OrderByListBuilder<ClickTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Click>(
      where: where(Click.t),
      orderBy: orderBy?.call(Click.t),
      orderByList: orderByList?.call(Click.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClickTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Click>(
      where: where?.call(Click.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Click] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClickTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Click>(
      where: where(Click.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
