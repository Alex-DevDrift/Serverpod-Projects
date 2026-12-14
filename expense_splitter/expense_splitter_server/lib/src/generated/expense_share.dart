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

abstract class ExpenseShare
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ExpenseShare._({
    this.id,
    required this.expenseId,
    required this.userId,
    required this.shareCents,
  });

  factory ExpenseShare({
    int? id,
    required int expenseId,
    required String userId,
    required int shareCents,
  }) = _ExpenseShareImpl;

  factory ExpenseShare.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpenseShare(
      id: jsonSerialization['id'] as int?,
      expenseId: jsonSerialization['expenseId'] as int,
      userId: jsonSerialization['userId'] as String,
      shareCents: jsonSerialization['shareCents'] as int,
    );
  }

  static final t = ExpenseShareTable();

  static const db = ExpenseShareRepository._();

  @override
  int? id;

  int expenseId;

  String userId;

  int shareCents;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ExpenseShare]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExpenseShare copyWith({
    int? id,
    int? expenseId,
    String? userId,
    int? shareCents,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpenseShare',
      if (id != null) 'id': id,
      'expenseId': expenseId,
      'userId': userId,
      'shareCents': shareCents,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpenseShare',
      if (id != null) 'id': id,
      'expenseId': expenseId,
      'userId': userId,
      'shareCents': shareCents,
    };
  }

  static ExpenseShareInclude include() {
    return ExpenseShareInclude._();
  }

  static ExpenseShareIncludeList includeList({
    _is.WhereExpressionBuilder<ExpenseShareTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpenseShareTable>? orderBy,
    _is.OrderByListBuilder<ExpenseShareTable>? orderByList,
    ExpenseShareInclude? include,
  }) {
    return ExpenseShareIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpenseShare.t),
      orderByList: orderByList?.call(ExpenseShare.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExpenseShareImpl extends ExpenseShare {
  _ExpenseShareImpl({
    int? id,
    required int expenseId,
    required String userId,
    required int shareCents,
  }) : super._(
         id: id,
         expenseId: expenseId,
         userId: userId,
         shareCents: shareCents,
       );

  /// Returns a shallow copy of this [ExpenseShare]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExpenseShare copyWith({
    Object? id = _Undefined,
    int? expenseId,
    String? userId,
    int? shareCents,
  }) {
    return ExpenseShare(
      id: id is int? ? id : this.id,
      expenseId: expenseId ?? this.expenseId,
      userId: userId ?? this.userId,
      shareCents: shareCents ?? this.shareCents,
    );
  }
}

class ExpenseShareUpdateTable extends _is.UpdateTable<ExpenseShareTable> {
  ExpenseShareUpdateTable(super.table);

  _is.ColumnValue<int, int> expenseId(int value) => _is.ColumnValue(
    table.expenseId,
    value,
  );

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> shareCents(int value) => _is.ColumnValue(
    table.shareCents,
    value,
  );
}

class ExpenseShareTable extends _is.Table<int?> {
  ExpenseShareTable({super.tableRelation}) : super(tableName: 'expense_share') {
    updateTable = ExpenseShareUpdateTable(this);
    expenseId = _is.ColumnInt(
      'expenseId',
      this,
    );
    userId = _is.ColumnString(
      'userId',
      this,
    );
    shareCents = _is.ColumnInt(
      'shareCents',
      this,
    );
  }

  late final ExpenseShareUpdateTable updateTable;

  late final _is.ColumnInt expenseId;

  late final _is.ColumnString userId;

  late final _is.ColumnInt shareCents;

  @override
  List<_is.Column> get columns => [
    id,
    expenseId,
    userId,
    shareCents,
  ];
}

class ExpenseShareInclude extends _is.IncludeObject {
  ExpenseShareInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ExpenseShare.t;
}

class ExpenseShareIncludeList extends _is.IncludeList {
  ExpenseShareIncludeList._({
    _is.WhereExpressionBuilder<ExpenseShareTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExpenseShare.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ExpenseShare.t;
}

class ExpenseShareRepository {
  const ExpenseShareRepository._();

  /// Returns a list of [ExpenseShare]s matching the given query parameters.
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
  Future<List<ExpenseShare>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpenseShareTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpenseShareTable>? orderBy,
    _is.OrderByListBuilder<ExpenseShareTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ExpenseShare>(
      where: where?.call(ExpenseShare.t),
      orderBy: orderBy?.call(ExpenseShare.t),
      orderByList: orderByList?.call(ExpenseShare.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ExpenseShare]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ExpenseShare.t`.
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
  _ida.Stream<List<ExpenseShare>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpenseShareTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpenseShareTable>? orderBy,
    _is.OrderByListBuilder<ExpenseShareTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ExpenseShare>(
      where: where?.call(ExpenseShare.t),
      orderBy: orderBy?.call(ExpenseShare.t),
      orderByList: orderByList?.call(ExpenseShare.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ExpenseShare] matching the given query parameters.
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
  Future<ExpenseShare?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpenseShareTable>? where,
    int? offset,
    _is.OrderByBuilder<ExpenseShareTable>? orderBy,
    _is.OrderByListBuilder<ExpenseShareTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ExpenseShare>(
      where: where?.call(ExpenseShare.t),
      orderBy: orderBy?.call(ExpenseShare.t),
      orderByList: orderByList?.call(ExpenseShare.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ExpenseShare] by its [id] or null if no such row exists.
  Future<ExpenseShare?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ExpenseShare>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ExpenseShare]s in the list and returns the inserted rows.
  ///
  /// The returned [ExpenseShare]s will have their `id` fields set.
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
  Future<List<ExpenseShare>> insert(
    _is.DatabaseSession session,
    List<ExpenseShare> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ExpenseShare>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ExpenseShare] and returns the inserted row.
  ///
  /// The returned [ExpenseShare] will have its `id` field set.
  Future<ExpenseShare> insertRow(
    _is.DatabaseSession session,
    ExpenseShare row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExpenseShare>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ExpenseShare]s in the list and returns the resulting rows.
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
  /// The returned [ExpenseShare]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpenseShare>> upsert(
    _is.DatabaseSession session,
    List<ExpenseShare> rows, {
    required _is.ColumnSelections<ExpenseShareTable> conflictColumns,
    _is.ColumnSelections<ExpenseShareTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpenseShareTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ExpenseShare>(
      rows,
      conflictColumns: conflictColumns(ExpenseShare.t),
      updateColumns: updateColumns?.call(ExpenseShare.t),
      updateWhere: updateWhere?.call(ExpenseShare.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ExpenseShare] and returns the resulting row.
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
  /// The returned [ExpenseShare] will have its `id` field set.
  Future<ExpenseShare?> upsertRow(
    _is.DatabaseSession session,
    ExpenseShare row, {
    required _is.ColumnSelections<ExpenseShareTable> conflictColumns,
    _is.ColumnSelections<ExpenseShareTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpenseShareTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ExpenseShare>(
      row,
      conflictColumns: conflictColumns(ExpenseShare.t),
      updateColumns: updateColumns?.call(ExpenseShare.t),
      updateWhere: updateWhere?.call(ExpenseShare.t),
      transaction: transaction,
    );
  }

  /// Updates all [ExpenseShare]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpenseShare>> update(
    _is.DatabaseSession session,
    List<ExpenseShare> rows, {
    _is.ColumnSelections<ExpenseShareTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ExpenseShare>(
      rows,
      columns: columns?.call(ExpenseShare.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ExpenseShare]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExpenseShare> updateRow(
    _is.DatabaseSession session,
    ExpenseShare row, {
    _is.ColumnSelections<ExpenseShareTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExpenseShare>(
      row,
      columns: columns?.call(ExpenseShare.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExpenseShare] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExpenseShare?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ExpenseShareUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ExpenseShare>(
      id,
      columnValues: columnValues(ExpenseShare.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExpenseShare]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpenseShare>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ExpenseShareUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ExpenseShareTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpenseShareTable>? orderBy,
    _is.OrderByListBuilder<ExpenseShareTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ExpenseShare>(
      columnValues: columnValues(ExpenseShare.t.updateTable),
      where: where(ExpenseShare.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpenseShare.t),
      orderByList: orderByList?.call(ExpenseShare.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ExpenseShare]s in the list and returns the deleted rows.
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
  Future<List<ExpenseShare>> delete(
    _is.DatabaseSession session,
    List<ExpenseShare> rows, {
    _is.OrderByBuilder<ExpenseShareTable>? orderBy,
    _is.OrderByListBuilder<ExpenseShareTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ExpenseShare>(
      rows,
      orderBy: orderBy?.call(ExpenseShare.t),
      orderByList: orderByList?.call(ExpenseShare.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ExpenseShare].
  Future<ExpenseShare> deleteRow(
    _is.DatabaseSession session,
    ExpenseShare row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExpenseShare>(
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
  Future<List<ExpenseShare>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpenseShareTable> where,
    _is.OrderByBuilder<ExpenseShareTable>? orderBy,
    _is.OrderByListBuilder<ExpenseShareTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ExpenseShare>(
      where: where(ExpenseShare.t),
      orderBy: orderBy?.call(ExpenseShare.t),
      orderByList: orderByList?.call(ExpenseShare.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpenseShareTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ExpenseShare>(
      where: where?.call(ExpenseShare.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ExpenseShare] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpenseShareTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ExpenseShare>(
      where: where(ExpenseShare.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
