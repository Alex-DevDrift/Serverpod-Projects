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

abstract class BoardCard
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BoardCard._({
    this.id,
    required this.boardId,
    required this.columnId,
    required this.title,
    required this.description,
    this.assigneeId,
    this.dueDate,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BoardCard({
    int? id,
    required int boardId,
    required int columnId,
    required String title,
    required String description,
    String? assigneeId,
    DateTime? dueDate,
    required int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _BoardCardImpl;

  factory BoardCard.fromJson(Map<String, dynamic> jsonSerialization) {
    return BoardCard(
      id: jsonSerialization['id'] as int?,
      boardId: jsonSerialization['boardId'] as int,
      columnId: jsonSerialization['columnId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      assigneeId: jsonSerialization['assigneeId'] as String?,
      dueDate: jsonSerialization['dueDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      sortOrder: jsonSerialization['sortOrder'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = BoardCardTable();

  static const db = BoardCardRepository._();

  @override
  int? id;

  int boardId;

  int columnId;

  String title;

  String description;

  String? assigneeId;

  DateTime? dueDate;

  int sortOrder;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BoardCard]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BoardCard copyWith({
    int? id,
    int? boardId,
    int? columnId,
    String? title,
    String? description,
    String? assigneeId,
    DateTime? dueDate = const _is.$UndefinedDateTime(),
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BoardCard',
      if (id != null) 'id': id,
      'boardId': boardId,
      'columnId': columnId,
      'title': title,
      'description': description,
      if (assigneeId != null) 'assigneeId': assigneeId,
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BoardCard',
      if (id != null) 'id': id,
      'boardId': boardId,
      'columnId': columnId,
      'title': title,
      'description': description,
      if (assigneeId != null) 'assigneeId': assigneeId,
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static BoardCardInclude include() {
    return BoardCardInclude._();
  }

  static BoardCardIncludeList includeList({
    _is.WhereExpressionBuilder<BoardCardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BoardCardTable>? orderBy,
    _is.OrderByListBuilder<BoardCardTable>? orderByList,
    BoardCardInclude? include,
  }) {
    return BoardCardIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BoardCard.t),
      orderByList: orderByList?.call(BoardCard.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BoardCardImpl extends BoardCard {
  _BoardCardImpl({
    int? id,
    required int boardId,
    required int columnId,
    required String title,
    required String description,
    String? assigneeId,
    DateTime? dueDate,
    required int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         boardId: boardId,
         columnId: columnId,
         title: title,
         description: description,
         assigneeId: assigneeId,
         dueDate: dueDate,
         sortOrder: sortOrder,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [BoardCard]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BoardCard copyWith({
    Object? id = _Undefined,
    int? boardId,
    int? columnId,
    String? title,
    String? description,
    Object? assigneeId = _Undefined,
    DateTime? dueDate = const _is.$UndefinedDateTime(),
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BoardCard(
      id: id is int? ? id : this.id,
      boardId: boardId ?? this.boardId,
      columnId: columnId ?? this.columnId,
      title: title ?? this.title,
      description: description ?? this.description,
      assigneeId: assigneeId is String? ? assigneeId : this.assigneeId,
      dueDate: dueDate is _is.UndefinedSentinel ? this.dueDate : dueDate,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class BoardCardUpdateTable extends _is.UpdateTable<BoardCardTable> {
  BoardCardUpdateTable(super.table);

  _is.ColumnValue<int, int> boardId(int value) => _is.ColumnValue(
    table.boardId,
    value,
  );

  _is.ColumnValue<int, int> columnId(int value) => _is.ColumnValue(
    table.columnId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> assigneeId(String? value) => _is.ColumnValue(
    table.assigneeId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> dueDate(DateTime? value) =>
      _is.ColumnValue(
        table.dueDate,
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

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class BoardCardTable extends _is.Table<int?> {
  BoardCardTable({super.tableRelation}) : super(tableName: 'board_card') {
    updateTable = BoardCardUpdateTable(this);
    boardId = _is.ColumnInt(
      'boardId',
      this,
    );
    columnId = _is.ColumnInt(
      'columnId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    assigneeId = _is.ColumnString(
      'assigneeId',
      this,
    );
    dueDate = _is.ColumnDateTime(
      'dueDate',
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
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final BoardCardUpdateTable updateTable;

  late final _is.ColumnInt boardId;

  late final _is.ColumnInt columnId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString assigneeId;

  late final _is.ColumnDateTime dueDate;

  late final _is.ColumnInt sortOrder;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    boardId,
    columnId,
    title,
    description,
    assigneeId,
    dueDate,
    sortOrder,
    createdAt,
    updatedAt,
  ];
}

class BoardCardInclude extends _is.IncludeObject {
  BoardCardInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BoardCard.t;
}

class BoardCardIncludeList extends _is.IncludeList {
  BoardCardIncludeList._({
    _is.WhereExpressionBuilder<BoardCardTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BoardCard.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BoardCard.t;
}

class BoardCardRepository {
  const BoardCardRepository._();

  /// Returns a list of [BoardCard]s matching the given query parameters.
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
  Future<List<BoardCard>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BoardCardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BoardCardTable>? orderBy,
    _is.OrderByListBuilder<BoardCardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BoardCard>(
      where: where?.call(BoardCard.t),
      orderBy: orderBy?.call(BoardCard.t),
      orderByList: orderByList?.call(BoardCard.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BoardCard]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BoardCard.t`.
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
  _ida.Stream<List<BoardCard>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BoardCardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BoardCardTable>? orderBy,
    _is.OrderByListBuilder<BoardCardTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BoardCard>(
      where: where?.call(BoardCard.t),
      orderBy: orderBy?.call(BoardCard.t),
      orderByList: orderByList?.call(BoardCard.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BoardCard] matching the given query parameters.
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
  Future<BoardCard?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BoardCardTable>? where,
    int? offset,
    _is.OrderByBuilder<BoardCardTable>? orderBy,
    _is.OrderByListBuilder<BoardCardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BoardCard>(
      where: where?.call(BoardCard.t),
      orderBy: orderBy?.call(BoardCard.t),
      orderByList: orderByList?.call(BoardCard.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BoardCard] by its [id] or null if no such row exists.
  Future<BoardCard?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BoardCard>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BoardCard]s in the list and returns the inserted rows.
  ///
  /// The returned [BoardCard]s will have their `id` fields set.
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
  Future<List<BoardCard>> insert(
    _is.DatabaseSession session,
    List<BoardCard> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BoardCard>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BoardCard] and returns the inserted row.
  ///
  /// The returned [BoardCard] will have its `id` field set.
  Future<BoardCard> insertRow(
    _is.DatabaseSession session,
    BoardCard row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BoardCard>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BoardCard]s in the list and returns the resulting rows.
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
  /// The returned [BoardCard]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BoardCard>> upsert(
    _is.DatabaseSession session,
    List<BoardCard> rows, {
    required _is.ColumnSelections<BoardCardTable> conflictColumns,
    _is.ColumnSelections<BoardCardTable>? updateColumns,
    _is.WhereExpressionBuilder<BoardCardTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BoardCard>(
      rows,
      conflictColumns: conflictColumns(BoardCard.t),
      updateColumns: updateColumns?.call(BoardCard.t),
      updateWhere: updateWhere?.call(BoardCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BoardCard] and returns the resulting row.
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
  /// The returned [BoardCard] will have its `id` field set.
  Future<BoardCard?> upsertRow(
    _is.DatabaseSession session,
    BoardCard row, {
    required _is.ColumnSelections<BoardCardTable> conflictColumns,
    _is.ColumnSelections<BoardCardTable>? updateColumns,
    _is.WhereExpressionBuilder<BoardCardTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BoardCard>(
      row,
      conflictColumns: conflictColumns(BoardCard.t),
      updateColumns: updateColumns?.call(BoardCard.t),
      updateWhere: updateWhere?.call(BoardCard.t),
      transaction: transaction,
    );
  }

  /// Updates all [BoardCard]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BoardCard>> update(
    _is.DatabaseSession session,
    List<BoardCard> rows, {
    _is.ColumnSelections<BoardCardTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BoardCard>(
      rows,
      columns: columns?.call(BoardCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BoardCard]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BoardCard> updateRow(
    _is.DatabaseSession session,
    BoardCard row, {
    _is.ColumnSelections<BoardCardTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BoardCard>(
      row,
      columns: columns?.call(BoardCard.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BoardCard] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BoardCard?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BoardCardUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BoardCard>(
      id,
      columnValues: columnValues(BoardCard.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BoardCard]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BoardCard>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BoardCardUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BoardCardTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BoardCardTable>? orderBy,
    _is.OrderByListBuilder<BoardCardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BoardCard>(
      columnValues: columnValues(BoardCard.t.updateTable),
      where: where(BoardCard.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BoardCard.t),
      orderByList: orderByList?.call(BoardCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BoardCard]s in the list and returns the deleted rows.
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
  Future<List<BoardCard>> delete(
    _is.DatabaseSession session,
    List<BoardCard> rows, {
    _is.OrderByBuilder<BoardCardTable>? orderBy,
    _is.OrderByListBuilder<BoardCardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BoardCard>(
      rows,
      orderBy: orderBy?.call(BoardCard.t),
      orderByList: orderByList?.call(BoardCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BoardCard].
  Future<BoardCard> deleteRow(
    _is.DatabaseSession session,
    BoardCard row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BoardCard>(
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
  Future<List<BoardCard>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BoardCardTable> where,
    _is.OrderByBuilder<BoardCardTable>? orderBy,
    _is.OrderByListBuilder<BoardCardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BoardCard>(
      where: where(BoardCard.t),
      orderBy: orderBy?.call(BoardCard.t),
      orderByList: orderByList?.call(BoardCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BoardCardTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BoardCard>(
      where: where?.call(BoardCard.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BoardCard] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BoardCardTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BoardCard>(
      where: where(BoardCard.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
