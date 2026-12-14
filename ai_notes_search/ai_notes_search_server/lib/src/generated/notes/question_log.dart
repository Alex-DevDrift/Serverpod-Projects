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

abstract class QuestionLog
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QuestionLog._({
    this.id,
    required this.ownerId,
    required this.question,
    required this.answerSummary,
    required this.citedChunkIdsJson,
    required this.createdAt,
  });

  factory QuestionLog({
    int? id,
    required _is.UuidValue ownerId,
    required String question,
    required String answerSummary,
    required String citedChunkIdsJson,
    required DateTime createdAt,
  }) = _QuestionLogImpl;

  factory QuestionLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestionLog(
      id: jsonSerialization['id'] as int?,
      ownerId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      question: jsonSerialization['question'] as String,
      answerSummary: jsonSerialization['answerSummary'] as String,
      citedChunkIdsJson: jsonSerialization['citedChunkIdsJson'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = QuestionLogTable();

  static const db = QuestionLogRepository._();

  @override
  int? id;

  _is.UuidValue ownerId;

  String question;

  String answerSummary;

  String citedChunkIdsJson;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QuestionLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuestionLog copyWith({
    int? id,
    _is.UuidValue? ownerId,
    String? question,
    String? answerSummary,
    String? citedChunkIdsJson,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestionLog',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'question': question,
      'answerSummary': answerSummary,
      'citedChunkIdsJson': citedChunkIdsJson,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestionLog',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'question': question,
      'answerSummary': answerSummary,
      'citedChunkIdsJson': citedChunkIdsJson,
      'createdAt': createdAt.toJson(),
    };
  }

  static QuestionLogInclude include() {
    return QuestionLogInclude._();
  }

  static QuestionLogIncludeList includeList({
    _is.WhereExpressionBuilder<QuestionLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionLogTable>? orderBy,
    _is.OrderByListBuilder<QuestionLogTable>? orderByList,
    QuestionLogInclude? include,
  }) {
    return QuestionLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestionLog.t),
      orderByList: orderByList?.call(QuestionLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestionLogImpl extends QuestionLog {
  _QuestionLogImpl({
    int? id,
    required _is.UuidValue ownerId,
    required String question,
    required String answerSummary,
    required String citedChunkIdsJson,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         question: question,
         answerSummary: answerSummary,
         citedChunkIdsJson: citedChunkIdsJson,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [QuestionLog]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuestionLog copyWith({
    Object? id = _Undefined,
    _is.UuidValue? ownerId,
    String? question,
    String? answerSummary,
    String? citedChunkIdsJson,
    DateTime? createdAt,
  }) {
    return QuestionLog(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      question: question ?? this.question,
      answerSummary: answerSummary ?? this.answerSummary,
      citedChunkIdsJson: citedChunkIdsJson ?? this.citedChunkIdsJson,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class QuestionLogUpdateTable extends _is.UpdateTable<QuestionLogTable> {
  QuestionLogUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.ownerId,
        value,
      );

  _is.ColumnValue<String, String> question(String value) => _is.ColumnValue(
    table.question,
    value,
  );

  _is.ColumnValue<String, String> answerSummary(String value) =>
      _is.ColumnValue(
        table.answerSummary,
        value,
      );

  _is.ColumnValue<String, String> citedChunkIdsJson(String value) =>
      _is.ColumnValue(
        table.citedChunkIdsJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class QuestionLogTable extends _is.Table<int?> {
  QuestionLogTable({super.tableRelation}) : super(tableName: 'question_log') {
    updateTable = QuestionLogUpdateTable(this);
    ownerId = _is.ColumnUuid(
      'ownerId',
      this,
    );
    question = _is.ColumnString(
      'question',
      this,
    );
    answerSummary = _is.ColumnString(
      'answerSummary',
      this,
    );
    citedChunkIdsJson = _is.ColumnString(
      'citedChunkIdsJson',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final QuestionLogUpdateTable updateTable;

  late final _is.ColumnUuid ownerId;

  late final _is.ColumnString question;

  late final _is.ColumnString answerSummary;

  late final _is.ColumnString citedChunkIdsJson;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    question,
    answerSummary,
    citedChunkIdsJson,
    createdAt,
  ];
}

class QuestionLogInclude extends _is.IncludeObject {
  QuestionLogInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QuestionLog.t;
}

class QuestionLogIncludeList extends _is.IncludeList {
  QuestionLogIncludeList._({
    _is.WhereExpressionBuilder<QuestionLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuestionLog.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QuestionLog.t;
}

class QuestionLogRepository {
  const QuestionLogRepository._();

  /// Returns a list of [QuestionLog]s matching the given query parameters.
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
  Future<List<QuestionLog>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionLogTable>? orderBy,
    _is.OrderByListBuilder<QuestionLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuestionLog>(
      where: where?.call(QuestionLog.t),
      orderBy: orderBy?.call(QuestionLog.t),
      orderByList: orderByList?.call(QuestionLog.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QuestionLog]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QuestionLog.t`.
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
  _ida.Stream<List<QuestionLog>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionLogTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionLogTable>? orderBy,
    _is.OrderByListBuilder<QuestionLogTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QuestionLog>(
      where: where?.call(QuestionLog.t),
      orderBy: orderBy?.call(QuestionLog.t),
      orderByList: orderByList?.call(QuestionLog.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QuestionLog] matching the given query parameters.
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
  Future<QuestionLog?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionLogTable>? where,
    int? offset,
    _is.OrderByBuilder<QuestionLogTable>? orderBy,
    _is.OrderByListBuilder<QuestionLogTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuestionLog>(
      where: where?.call(QuestionLog.t),
      orderBy: orderBy?.call(QuestionLog.t),
      orderByList: orderByList?.call(QuestionLog.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuestionLog] by its [id] or null if no such row exists.
  Future<QuestionLog?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuestionLog>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuestionLog]s in the list and returns the inserted rows.
  ///
  /// The returned [QuestionLog]s will have their `id` fields set.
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
  Future<List<QuestionLog>> insert(
    _is.DatabaseSession session,
    List<QuestionLog> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuestionLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuestionLog] and returns the inserted row.
  ///
  /// The returned [QuestionLog] will have its `id` field set.
  Future<QuestionLog> insertRow(
    _is.DatabaseSession session,
    QuestionLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuestionLog>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuestionLog]s in the list and returns the resulting rows.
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
  /// The returned [QuestionLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestionLog>> upsert(
    _is.DatabaseSession session,
    List<QuestionLog> rows, {
    required _is.ColumnSelections<QuestionLogTable> conflictColumns,
    _is.ColumnSelections<QuestionLogTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestionLogTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuestionLog>(
      rows,
      conflictColumns: conflictColumns(QuestionLog.t),
      updateColumns: updateColumns?.call(QuestionLog.t),
      updateWhere: updateWhere?.call(QuestionLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuestionLog] and returns the resulting row.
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
  /// The returned [QuestionLog] will have its `id` field set.
  Future<QuestionLog?> upsertRow(
    _is.DatabaseSession session,
    QuestionLog row, {
    required _is.ColumnSelections<QuestionLogTable> conflictColumns,
    _is.ColumnSelections<QuestionLogTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestionLogTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuestionLog>(
      row,
      conflictColumns: conflictColumns(QuestionLog.t),
      updateColumns: updateColumns?.call(QuestionLog.t),
      updateWhere: updateWhere?.call(QuestionLog.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuestionLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestionLog>> update(
    _is.DatabaseSession session,
    List<QuestionLog> rows, {
    _is.ColumnSelections<QuestionLogTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuestionLog>(
      rows,
      columns: columns?.call(QuestionLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuestionLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuestionLog> updateRow(
    _is.DatabaseSession session,
    QuestionLog row, {
    _is.ColumnSelections<QuestionLogTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuestionLog>(
      row,
      columns: columns?.call(QuestionLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuestionLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuestionLog?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QuestionLogUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuestionLog>(
      id,
      columnValues: columnValues(QuestionLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuestionLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestionLog>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuestionLogUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuestionLogTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionLogTable>? orderBy,
    _is.OrderByListBuilder<QuestionLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuestionLog>(
      columnValues: columnValues(QuestionLog.t.updateTable),
      where: where(QuestionLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestionLog.t),
      orderByList: orderByList?.call(QuestionLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuestionLog]s in the list and returns the deleted rows.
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
  Future<List<QuestionLog>> delete(
    _is.DatabaseSession session,
    List<QuestionLog> rows, {
    _is.OrderByBuilder<QuestionLogTable>? orderBy,
    _is.OrderByListBuilder<QuestionLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuestionLog>(
      rows,
      orderBy: orderBy?.call(QuestionLog.t),
      orderByList: orderByList?.call(QuestionLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuestionLog].
  Future<QuestionLog> deleteRow(
    _is.DatabaseSession session,
    QuestionLog row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuestionLog>(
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
  Future<List<QuestionLog>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestionLogTable> where,
    _is.OrderByBuilder<QuestionLogTable>? orderBy,
    _is.OrderByListBuilder<QuestionLogTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuestionLog>(
      where: where(QuestionLog.t),
      orderBy: orderBy?.call(QuestionLog.t),
      orderByList: orderByList?.call(QuestionLog.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionLogTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuestionLog>(
      where: where?.call(QuestionLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuestionLog] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestionLogTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuestionLog>(
      where: where(QuestionLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
