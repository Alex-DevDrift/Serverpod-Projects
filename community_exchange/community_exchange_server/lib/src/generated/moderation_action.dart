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

abstract class ModerationAction
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ModerationAction._({
    this.id,
    required this.communityId,
    required this.moderatorId,
    required this.action,
    required this.targetId,
    required this.reason,
    required this.createdAt,
  });

  factory ModerationAction({
    int? id,
    required int communityId,
    required String moderatorId,
    required String action,
    required String targetId,
    required String reason,
    required DateTime createdAt,
  }) = _ModerationActionImpl;

  factory ModerationAction.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationAction(
      id: jsonSerialization['id'] as int?,
      communityId: jsonSerialization['communityId'] as int,
      moderatorId: jsonSerialization['moderatorId'] as String,
      action: jsonSerialization['action'] as String,
      targetId: jsonSerialization['targetId'] as String,
      reason: jsonSerialization['reason'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ModerationActionTable();

  static const db = ModerationActionRepository._();

  @override
  int? id;

  int communityId;

  String moderatorId;

  String action;

  String targetId;

  String reason;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ModerationAction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ModerationAction copyWith({
    int? id,
    int? communityId,
    String? moderatorId,
    String? action,
    String? targetId,
    String? reason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationAction',
      if (id != null) 'id': id,
      'communityId': communityId,
      'moderatorId': moderatorId,
      'action': action,
      'targetId': targetId,
      'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationAction',
      if (id != null) 'id': id,
      'communityId': communityId,
      'moderatorId': moderatorId,
      'action': action,
      'targetId': targetId,
      'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  static ModerationActionInclude include() {
    return ModerationActionInclude._();
  }

  static ModerationActionIncludeList includeList({
    _is.WhereExpressionBuilder<ModerationActionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationActionTable>? orderBy,
    _is.OrderByListBuilder<ModerationActionTable>? orderByList,
    ModerationActionInclude? include,
  }) {
    return ModerationActionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModerationAction.t),
      orderByList: orderByList?.call(ModerationAction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModerationActionImpl extends ModerationAction {
  _ModerationActionImpl({
    int? id,
    required int communityId,
    required String moderatorId,
    required String action,
    required String targetId,
    required String reason,
    required DateTime createdAt,
  }) : super._(
         id: id,
         communityId: communityId,
         moderatorId: moderatorId,
         action: action,
         targetId: targetId,
         reason: reason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ModerationAction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ModerationAction copyWith({
    Object? id = _Undefined,
    int? communityId,
    String? moderatorId,
    String? action,
    String? targetId,
    String? reason,
    DateTime? createdAt,
  }) {
    return ModerationAction(
      id: id is int? ? id : this.id,
      communityId: communityId ?? this.communityId,
      moderatorId: moderatorId ?? this.moderatorId,
      action: action ?? this.action,
      targetId: targetId ?? this.targetId,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ModerationActionUpdateTable
    extends _is.UpdateTable<ModerationActionTable> {
  ModerationActionUpdateTable(super.table);

  _is.ColumnValue<int, int> communityId(int value) => _is.ColumnValue(
    table.communityId,
    value,
  );

  _is.ColumnValue<String, String> moderatorId(String value) => _is.ColumnValue(
    table.moderatorId,
    value,
  );

  _is.ColumnValue<String, String> action(String value) => _is.ColumnValue(
    table.action,
    value,
  );

  _is.ColumnValue<String, String> targetId(String value) => _is.ColumnValue(
    table.targetId,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ModerationActionTable extends _is.Table<int?> {
  ModerationActionTable({super.tableRelation})
    : super(tableName: 'moderation_action') {
    updateTable = ModerationActionUpdateTable(this);
    communityId = _is.ColumnInt(
      'communityId',
      this,
    );
    moderatorId = _is.ColumnString(
      'moderatorId',
      this,
    );
    action = _is.ColumnString(
      'action',
      this,
    );
    targetId = _is.ColumnString(
      'targetId',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ModerationActionUpdateTable updateTable;

  late final _is.ColumnInt communityId;

  late final _is.ColumnString moderatorId;

  late final _is.ColumnString action;

  late final _is.ColumnString targetId;

  late final _is.ColumnString reason;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    communityId,
    moderatorId,
    action,
    targetId,
    reason,
    createdAt,
  ];
}

class ModerationActionInclude extends _is.IncludeObject {
  ModerationActionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ModerationAction.t;
}

class ModerationActionIncludeList extends _is.IncludeList {
  ModerationActionIncludeList._({
    _is.WhereExpressionBuilder<ModerationActionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ModerationAction.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ModerationAction.t;
}

class ModerationActionRepository {
  const ModerationActionRepository._();

  /// Returns a list of [ModerationAction]s matching the given query parameters.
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
  Future<List<ModerationAction>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationActionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationActionTable>? orderBy,
    _is.OrderByListBuilder<ModerationActionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ModerationAction>(
      where: where?.call(ModerationAction.t),
      orderBy: orderBy?.call(ModerationAction.t),
      orderByList: orderByList?.call(ModerationAction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ModerationAction]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ModerationAction.t`.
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
  _ida.Stream<List<ModerationAction>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationActionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationActionTable>? orderBy,
    _is.OrderByListBuilder<ModerationActionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ModerationAction>(
      where: where?.call(ModerationAction.t),
      orderBy: orderBy?.call(ModerationAction.t),
      orderByList: orderByList?.call(ModerationAction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ModerationAction] matching the given query parameters.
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
  Future<ModerationAction?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationActionTable>? where,
    int? offset,
    _is.OrderByBuilder<ModerationActionTable>? orderBy,
    _is.OrderByListBuilder<ModerationActionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ModerationAction>(
      where: where?.call(ModerationAction.t),
      orderBy: orderBy?.call(ModerationAction.t),
      orderByList: orderByList?.call(ModerationAction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ModerationAction] by its [id] or null if no such row exists.
  Future<ModerationAction?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ModerationAction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ModerationAction]s in the list and returns the inserted rows.
  ///
  /// The returned [ModerationAction]s will have their `id` fields set.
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
  Future<List<ModerationAction>> insert(
    _is.DatabaseSession session,
    List<ModerationAction> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ModerationAction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ModerationAction] and returns the inserted row.
  ///
  /// The returned [ModerationAction] will have its `id` field set.
  Future<ModerationAction> insertRow(
    _is.DatabaseSession session,
    ModerationAction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ModerationAction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ModerationAction]s in the list and returns the resulting rows.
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
  /// The returned [ModerationAction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationAction>> upsert(
    _is.DatabaseSession session,
    List<ModerationAction> rows, {
    required _is.ColumnSelections<ModerationActionTable> conflictColumns,
    _is.ColumnSelections<ModerationActionTable>? updateColumns,
    _is.WhereExpressionBuilder<ModerationActionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ModerationAction>(
      rows,
      conflictColumns: conflictColumns(ModerationAction.t),
      updateColumns: updateColumns?.call(ModerationAction.t),
      updateWhere: updateWhere?.call(ModerationAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ModerationAction] and returns the resulting row.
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
  /// The returned [ModerationAction] will have its `id` field set.
  Future<ModerationAction?> upsertRow(
    _is.DatabaseSession session,
    ModerationAction row, {
    required _is.ColumnSelections<ModerationActionTable> conflictColumns,
    _is.ColumnSelections<ModerationActionTable>? updateColumns,
    _is.WhereExpressionBuilder<ModerationActionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ModerationAction>(
      row,
      conflictColumns: conflictColumns(ModerationAction.t),
      updateColumns: updateColumns?.call(ModerationAction.t),
      updateWhere: updateWhere?.call(ModerationAction.t),
      transaction: transaction,
    );
  }

  /// Updates all [ModerationAction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationAction>> update(
    _is.DatabaseSession session,
    List<ModerationAction> rows, {
    _is.ColumnSelections<ModerationActionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ModerationAction>(
      rows,
      columns: columns?.call(ModerationAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ModerationAction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ModerationAction> updateRow(
    _is.DatabaseSession session,
    ModerationAction row, {
    _is.ColumnSelections<ModerationActionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ModerationAction>(
      row,
      columns: columns?.call(ModerationAction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ModerationAction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ModerationAction?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ModerationActionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ModerationAction>(
      id,
      columnValues: columnValues(ModerationAction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ModerationAction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationAction>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ModerationActionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ModerationActionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationActionTable>? orderBy,
    _is.OrderByListBuilder<ModerationActionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ModerationAction>(
      columnValues: columnValues(ModerationAction.t.updateTable),
      where: where(ModerationAction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModerationAction.t),
      orderByList: orderByList?.call(ModerationAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ModerationAction]s in the list and returns the deleted rows.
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
  Future<List<ModerationAction>> delete(
    _is.DatabaseSession session,
    List<ModerationAction> rows, {
    _is.OrderByBuilder<ModerationActionTable>? orderBy,
    _is.OrderByListBuilder<ModerationActionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ModerationAction>(
      rows,
      orderBy: orderBy?.call(ModerationAction.t),
      orderByList: orderByList?.call(ModerationAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ModerationAction].
  Future<ModerationAction> deleteRow(
    _is.DatabaseSession session,
    ModerationAction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ModerationAction>(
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
  Future<List<ModerationAction>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ModerationActionTable> where,
    _is.OrderByBuilder<ModerationActionTable>? orderBy,
    _is.OrderByListBuilder<ModerationActionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ModerationAction>(
      where: where(ModerationAction.t),
      orderBy: orderBy?.call(ModerationAction.t),
      orderByList: orderByList?.call(ModerationAction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationActionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ModerationAction>(
      where: where?.call(ModerationAction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ModerationAction] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ModerationActionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ModerationAction>(
      where: where(ModerationAction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
