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

abstract class Loan implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Loan._({
    this.id,
    required this.itemId,
    required this.memberId,
    required this.issuedByUserId,
    required this.issuedAt,
    required this.dueAt,
    this.returnedAt,
    required this.isOverdue,
  });

  factory Loan({
    int? id,
    required int itemId,
    required String memberId,
    required String issuedByUserId,
    required DateTime issuedAt,
    required DateTime dueAt,
    DateTime? returnedAt,
    required bool isOverdue,
  }) = _LoanImpl;

  factory Loan.fromJson(Map<String, dynamic> jsonSerialization) {
    return Loan(
      id: jsonSerialization['id'] as int?,
      itemId: jsonSerialization['itemId'] as int,
      memberId: jsonSerialization['memberId'] as String,
      issuedByUserId: jsonSerialization['issuedByUserId'] as String,
      issuedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['issuedAt'],
      ),
      dueAt: _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
      returnedAt: jsonSerialization['returnedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['returnedAt']),
      isOverdue: _is.BoolJsonExtension.fromJson(jsonSerialization['isOverdue']),
    );
  }

  static final t = LoanTable();

  static const db = LoanRepository._();

  @override
  int? id;

  int itemId;

  String memberId;

  String issuedByUserId;

  DateTime issuedAt;

  DateTime dueAt;

  DateTime? returnedAt;

  bool isOverdue;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Loan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Loan copyWith({
    int? id,
    int? itemId,
    String? memberId,
    String? issuedByUserId,
    DateTime? issuedAt,
    DateTime? dueAt,
    DateTime? returnedAt = const _is.$UndefinedDateTime(),
    bool? isOverdue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Loan',
      if (id != null) 'id': id,
      'itemId': itemId,
      'memberId': memberId,
      'issuedByUserId': issuedByUserId,
      'issuedAt': issuedAt.toJson(),
      'dueAt': dueAt.toJson(),
      if (returnedAt != null) 'returnedAt': returnedAt?.toJson(),
      'isOverdue': isOverdue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Loan',
      if (id != null) 'id': id,
      'itemId': itemId,
      'memberId': memberId,
      'issuedByUserId': issuedByUserId,
      'issuedAt': issuedAt.toJson(),
      'dueAt': dueAt.toJson(),
      if (returnedAt != null) 'returnedAt': returnedAt?.toJson(),
      'isOverdue': isOverdue,
    };
  }

  static LoanInclude include() {
    return LoanInclude._();
  }

  static LoanIncludeList includeList({
    _is.WhereExpressionBuilder<LoanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoanTable>? orderBy,
    _is.OrderByListBuilder<LoanTable>? orderByList,
    LoanInclude? include,
  }) {
    return LoanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Loan.t),
      orderByList: orderByList?.call(Loan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LoanImpl extends Loan {
  _LoanImpl({
    int? id,
    required int itemId,
    required String memberId,
    required String issuedByUserId,
    required DateTime issuedAt,
    required DateTime dueAt,
    DateTime? returnedAt,
    required bool isOverdue,
  }) : super._(
         id: id,
         itemId: itemId,
         memberId: memberId,
         issuedByUserId: issuedByUserId,
         issuedAt: issuedAt,
         dueAt: dueAt,
         returnedAt: returnedAt,
         isOverdue: isOverdue,
       );

  /// Returns a shallow copy of this [Loan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Loan copyWith({
    Object? id = _Undefined,
    int? itemId,
    String? memberId,
    String? issuedByUserId,
    DateTime? issuedAt,
    DateTime? dueAt,
    DateTime? returnedAt = const _is.$UndefinedDateTime(),
    bool? isOverdue,
  }) {
    return Loan(
      id: id is int? ? id : this.id,
      itemId: itemId ?? this.itemId,
      memberId: memberId ?? this.memberId,
      issuedByUserId: issuedByUserId ?? this.issuedByUserId,
      issuedAt: issuedAt ?? this.issuedAt,
      dueAt: dueAt ?? this.dueAt,
      returnedAt: returnedAt is _is.UndefinedSentinel
          ? this.returnedAt
          : returnedAt,
      isOverdue: isOverdue ?? this.isOverdue,
    );
  }
}

class LoanUpdateTable extends _is.UpdateTable<LoanTable> {
  LoanUpdateTable(super.table);

  _is.ColumnValue<int, int> itemId(int value) => _is.ColumnValue(
    table.itemId,
    value,
  );

  _is.ColumnValue<String, String> memberId(String value) => _is.ColumnValue(
    table.memberId,
    value,
  );

  _is.ColumnValue<String, String> issuedByUserId(String value) =>
      _is.ColumnValue(
        table.issuedByUserId,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> issuedAt(DateTime value) =>
      _is.ColumnValue(
        table.issuedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> dueAt(DateTime value) => _is.ColumnValue(
    table.dueAt,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> returnedAt(DateTime? value) =>
      _is.ColumnValue(
        table.returnedAt,
        value,
      );

  _is.ColumnValue<bool, bool> isOverdue(bool value) => _is.ColumnValue(
    table.isOverdue,
    value,
  );
}

class LoanTable extends _is.Table<int?> {
  LoanTable({super.tableRelation}) : super(tableName: 'loan') {
    updateTable = LoanUpdateTable(this);
    itemId = _is.ColumnInt(
      'itemId',
      this,
    );
    memberId = _is.ColumnString(
      'memberId',
      this,
    );
    issuedByUserId = _is.ColumnString(
      'issuedByUserId',
      this,
    );
    issuedAt = _is.ColumnDateTime(
      'issuedAt',
      this,
    );
    dueAt = _is.ColumnDateTime(
      'dueAt',
      this,
    );
    returnedAt = _is.ColumnDateTime(
      'returnedAt',
      this,
    );
    isOverdue = _is.ColumnBool(
      'isOverdue',
      this,
    );
  }

  late final LoanUpdateTable updateTable;

  late final _is.ColumnInt itemId;

  late final _is.ColumnString memberId;

  late final _is.ColumnString issuedByUserId;

  late final _is.ColumnDateTime issuedAt;

  late final _is.ColumnDateTime dueAt;

  late final _is.ColumnDateTime returnedAt;

  late final _is.ColumnBool isOverdue;

  @override
  List<_is.Column> get columns => [
    id,
    itemId,
    memberId,
    issuedByUserId,
    issuedAt,
    dueAt,
    returnedAt,
    isOverdue,
  ];
}

class LoanInclude extends _is.IncludeObject {
  LoanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Loan.t;
}

class LoanIncludeList extends _is.IncludeList {
  LoanIncludeList._({
    _is.WhereExpressionBuilder<LoanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Loan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Loan.t;
}

class LoanRepository {
  const LoanRepository._();

  /// Returns a list of [Loan]s matching the given query parameters.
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
  Future<List<Loan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoanTable>? orderBy,
    _is.OrderByListBuilder<LoanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Loan>(
      where: where?.call(Loan.t),
      orderBy: orderBy?.call(Loan.t),
      orderByList: orderByList?.call(Loan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Loan]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Loan.t`.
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
  _ida.Stream<List<Loan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoanTable>? orderBy,
    _is.OrderByListBuilder<LoanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Loan>(
      where: where?.call(Loan.t),
      orderBy: orderBy?.call(Loan.t),
      orderByList: orderByList?.call(Loan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Loan] matching the given query parameters.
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
  Future<Loan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoanTable>? where,
    int? offset,
    _is.OrderByBuilder<LoanTable>? orderBy,
    _is.OrderByListBuilder<LoanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Loan>(
      where: where?.call(Loan.t),
      orderBy: orderBy?.call(Loan.t),
      orderByList: orderByList?.call(Loan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Loan] by its [id] or null if no such row exists.
  Future<Loan?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Loan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Loan]s in the list and returns the inserted rows.
  ///
  /// The returned [Loan]s will have their `id` fields set.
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
  Future<List<Loan>> insert(
    _is.DatabaseSession session,
    List<Loan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Loan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Loan] and returns the inserted row.
  ///
  /// The returned [Loan] will have its `id` field set.
  Future<Loan> insertRow(
    _is.DatabaseSession session,
    Loan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Loan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Loan]s in the list and returns the resulting rows.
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
  /// The returned [Loan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Loan>> upsert(
    _is.DatabaseSession session,
    List<Loan> rows, {
    required _is.ColumnSelections<LoanTable> conflictColumns,
    _is.ColumnSelections<LoanTable>? updateColumns,
    _is.WhereExpressionBuilder<LoanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Loan>(
      rows,
      conflictColumns: conflictColumns(Loan.t),
      updateColumns: updateColumns?.call(Loan.t),
      updateWhere: updateWhere?.call(Loan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Loan] and returns the resulting row.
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
  /// The returned [Loan] will have its `id` field set.
  Future<Loan?> upsertRow(
    _is.DatabaseSession session,
    Loan row, {
    required _is.ColumnSelections<LoanTable> conflictColumns,
    _is.ColumnSelections<LoanTable>? updateColumns,
    _is.WhereExpressionBuilder<LoanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Loan>(
      row,
      conflictColumns: conflictColumns(Loan.t),
      updateColumns: updateColumns?.call(Loan.t),
      updateWhere: updateWhere?.call(Loan.t),
      transaction: transaction,
    );
  }

  /// Updates all [Loan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Loan>> update(
    _is.DatabaseSession session,
    List<Loan> rows, {
    _is.ColumnSelections<LoanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Loan>(
      rows,
      columns: columns?.call(Loan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Loan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Loan> updateRow(
    _is.DatabaseSession session,
    Loan row, {
    _is.ColumnSelections<LoanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Loan>(
      row,
      columns: columns?.call(Loan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Loan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Loan?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LoanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Loan>(
      id,
      columnValues: columnValues(Loan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Loan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Loan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LoanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LoanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoanTable>? orderBy,
    _is.OrderByListBuilder<LoanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Loan>(
      columnValues: columnValues(Loan.t.updateTable),
      where: where(Loan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Loan.t),
      orderByList: orderByList?.call(Loan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Loan]s in the list and returns the deleted rows.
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
  Future<List<Loan>> delete(
    _is.DatabaseSession session,
    List<Loan> rows, {
    _is.OrderByBuilder<LoanTable>? orderBy,
    _is.OrderByListBuilder<LoanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Loan>(
      rows,
      orderBy: orderBy?.call(Loan.t),
      orderByList: orderByList?.call(Loan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Loan].
  Future<Loan> deleteRow(
    _is.DatabaseSession session,
    Loan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Loan>(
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
  Future<List<Loan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LoanTable> where,
    _is.OrderByBuilder<LoanTable>? orderBy,
    _is.OrderByListBuilder<LoanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Loan>(
      where: where(Loan.t),
      orderBy: orderBy?.call(Loan.t),
      orderByList: orderByList?.call(Loan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Loan>(
      where: where?.call(Loan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Loan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LoanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Loan>(
      where: where(Loan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
