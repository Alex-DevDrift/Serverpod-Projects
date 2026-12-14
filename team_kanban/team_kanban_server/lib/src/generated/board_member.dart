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

abstract class BoardMember
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BoardMember._({
    this.id,
    required this.boardId,
    required this.userId,
    required this.role,
    required this.joinedAt,
  });

  factory BoardMember({
    int? id,
    required int boardId,
    required String userId,
    required String role,
    required DateTime joinedAt,
  }) = _BoardMemberImpl;

  factory BoardMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return BoardMember(
      id: jsonSerialization['id'] as int?,
      boardId: jsonSerialization['boardId'] as int,
      userId: jsonSerialization['userId'] as String,
      role: jsonSerialization['role'] as String,
      joinedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
    );
  }

  static final t = BoardMemberTable();

  static const db = BoardMemberRepository._();

  @override
  int? id;

  int boardId;

  String userId;

  String role;

  DateTime joinedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BoardMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BoardMember copyWith({
    int? id,
    int? boardId,
    String? userId,
    String? role,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BoardMember',
      if (id != null) 'id': id,
      'boardId': boardId,
      'userId': userId,
      'role': role,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BoardMember',
      if (id != null) 'id': id,
      'boardId': boardId,
      'userId': userId,
      'role': role,
      'joinedAt': joinedAt.toJson(),
    };
  }

  static BoardMemberInclude include() {
    return BoardMemberInclude._();
  }

  static BoardMemberIncludeList includeList({
    _is.WhereExpressionBuilder<BoardMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BoardMemberTable>? orderBy,
    _is.OrderByListBuilder<BoardMemberTable>? orderByList,
    BoardMemberInclude? include,
  }) {
    return BoardMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BoardMember.t),
      orderByList: orderByList?.call(BoardMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BoardMemberImpl extends BoardMember {
  _BoardMemberImpl({
    int? id,
    required int boardId,
    required String userId,
    required String role,
    required DateTime joinedAt,
  }) : super._(
         id: id,
         boardId: boardId,
         userId: userId,
         role: role,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [BoardMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BoardMember copyWith({
    Object? id = _Undefined,
    int? boardId,
    String? userId,
    String? role,
    DateTime? joinedAt,
  }) {
    return BoardMember(
      id: id is int? ? id : this.id,
      boardId: boardId ?? this.boardId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

class BoardMemberUpdateTable extends _is.UpdateTable<BoardMemberTable> {
  BoardMemberUpdateTable(super.table);

  _is.ColumnValue<int, int> boardId(int value) => _is.ColumnValue(
    table.boardId,
    value,
  );

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );
}

class BoardMemberTable extends _is.Table<int?> {
  BoardMemberTable({super.tableRelation}) : super(tableName: 'board_member') {
    updateTable = BoardMemberUpdateTable(this);
    boardId = _is.ColumnInt(
      'boardId',
      this,
    );
    userId = _is.ColumnString(
      'userId',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
    );
  }

  late final BoardMemberUpdateTable updateTable;

  late final _is.ColumnInt boardId;

  late final _is.ColumnString userId;

  late final _is.ColumnString role;

  late final _is.ColumnDateTime joinedAt;

  @override
  List<_is.Column> get columns => [
    id,
    boardId,
    userId,
    role,
    joinedAt,
  ];
}

class BoardMemberInclude extends _is.IncludeObject {
  BoardMemberInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BoardMember.t;
}

class BoardMemberIncludeList extends _is.IncludeList {
  BoardMemberIncludeList._({
    _is.WhereExpressionBuilder<BoardMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BoardMember.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BoardMember.t;
}

class BoardMemberRepository {
  const BoardMemberRepository._();

  /// Returns a list of [BoardMember]s matching the given query parameters.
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
  Future<List<BoardMember>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BoardMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BoardMemberTable>? orderBy,
    _is.OrderByListBuilder<BoardMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BoardMember>(
      where: where?.call(BoardMember.t),
      orderBy: orderBy?.call(BoardMember.t),
      orderByList: orderByList?.call(BoardMember.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BoardMember]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BoardMember.t`.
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
  _ida.Stream<List<BoardMember>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BoardMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BoardMemberTable>? orderBy,
    _is.OrderByListBuilder<BoardMemberTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BoardMember>(
      where: where?.call(BoardMember.t),
      orderBy: orderBy?.call(BoardMember.t),
      orderByList: orderByList?.call(BoardMember.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BoardMember] matching the given query parameters.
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
  Future<BoardMember?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BoardMemberTable>? where,
    int? offset,
    _is.OrderByBuilder<BoardMemberTable>? orderBy,
    _is.OrderByListBuilder<BoardMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BoardMember>(
      where: where?.call(BoardMember.t),
      orderBy: orderBy?.call(BoardMember.t),
      orderByList: orderByList?.call(BoardMember.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BoardMember] by its [id] or null if no such row exists.
  Future<BoardMember?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BoardMember>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BoardMember]s in the list and returns the inserted rows.
  ///
  /// The returned [BoardMember]s will have their `id` fields set.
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
  Future<List<BoardMember>> insert(
    _is.DatabaseSession session,
    List<BoardMember> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BoardMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BoardMember] and returns the inserted row.
  ///
  /// The returned [BoardMember] will have its `id` field set.
  Future<BoardMember> insertRow(
    _is.DatabaseSession session,
    BoardMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BoardMember>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BoardMember]s in the list and returns the resulting rows.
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
  /// The returned [BoardMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BoardMember>> upsert(
    _is.DatabaseSession session,
    List<BoardMember> rows, {
    required _is.ColumnSelections<BoardMemberTable> conflictColumns,
    _is.ColumnSelections<BoardMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<BoardMemberTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BoardMember>(
      rows,
      conflictColumns: conflictColumns(BoardMember.t),
      updateColumns: updateColumns?.call(BoardMember.t),
      updateWhere: updateWhere?.call(BoardMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BoardMember] and returns the resulting row.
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
  /// The returned [BoardMember] will have its `id` field set.
  Future<BoardMember?> upsertRow(
    _is.DatabaseSession session,
    BoardMember row, {
    required _is.ColumnSelections<BoardMemberTable> conflictColumns,
    _is.ColumnSelections<BoardMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<BoardMemberTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BoardMember>(
      row,
      conflictColumns: conflictColumns(BoardMember.t),
      updateColumns: updateColumns?.call(BoardMember.t),
      updateWhere: updateWhere?.call(BoardMember.t),
      transaction: transaction,
    );
  }

  /// Updates all [BoardMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BoardMember>> update(
    _is.DatabaseSession session,
    List<BoardMember> rows, {
    _is.ColumnSelections<BoardMemberTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BoardMember>(
      rows,
      columns: columns?.call(BoardMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BoardMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BoardMember> updateRow(
    _is.DatabaseSession session,
    BoardMember row, {
    _is.ColumnSelections<BoardMemberTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BoardMember>(
      row,
      columns: columns?.call(BoardMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BoardMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BoardMember?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BoardMemberUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BoardMember>(
      id,
      columnValues: columnValues(BoardMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BoardMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BoardMember>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BoardMemberUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BoardMemberTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BoardMemberTable>? orderBy,
    _is.OrderByListBuilder<BoardMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BoardMember>(
      columnValues: columnValues(BoardMember.t.updateTable),
      where: where(BoardMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BoardMember.t),
      orderByList: orderByList?.call(BoardMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BoardMember]s in the list and returns the deleted rows.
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
  Future<List<BoardMember>> delete(
    _is.DatabaseSession session,
    List<BoardMember> rows, {
    _is.OrderByBuilder<BoardMemberTable>? orderBy,
    _is.OrderByListBuilder<BoardMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BoardMember>(
      rows,
      orderBy: orderBy?.call(BoardMember.t),
      orderByList: orderByList?.call(BoardMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BoardMember].
  Future<BoardMember> deleteRow(
    _is.DatabaseSession session,
    BoardMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BoardMember>(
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
  Future<List<BoardMember>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BoardMemberTable> where,
    _is.OrderByBuilder<BoardMemberTable>? orderBy,
    _is.OrderByListBuilder<BoardMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BoardMember>(
      where: where(BoardMember.t),
      orderBy: orderBy?.call(BoardMember.t),
      orderByList: orderByList?.call(BoardMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BoardMemberTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BoardMember>(
      where: where?.call(BoardMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BoardMember] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BoardMemberTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BoardMember>(
      where: where(BoardMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
