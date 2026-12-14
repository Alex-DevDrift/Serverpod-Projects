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

abstract class AppointmentReminder
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AppointmentReminder._({
    this.id,
    required this.appointmentId,
    required this.userId,
    required this.message,
    required this.dueAt,
    required this.dismissed,
  });

  factory AppointmentReminder({
    int? id,
    required int appointmentId,
    required String userId,
    required String message,
    required DateTime dueAt,
    required bool dismissed,
  }) = _AppointmentReminderImpl;

  factory AppointmentReminder.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppointmentReminder(
      id: jsonSerialization['id'] as int?,
      appointmentId: jsonSerialization['appointmentId'] as int,
      userId: jsonSerialization['userId'] as String,
      message: jsonSerialization['message'] as String,
      dueAt: _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
      dismissed: _is.BoolJsonExtension.fromJson(jsonSerialization['dismissed']),
    );
  }

  static final t = AppointmentReminderTable();

  static const db = AppointmentReminderRepository._();

  @override
  int? id;

  int appointmentId;

  String userId;

  String message;

  DateTime dueAt;

  bool dismissed;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AppointmentReminder]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AppointmentReminder copyWith({
    int? id,
    int? appointmentId,
    String? userId,
    String? message,
    DateTime? dueAt,
    bool? dismissed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppointmentReminder',
      if (id != null) 'id': id,
      'appointmentId': appointmentId,
      'userId': userId,
      'message': message,
      'dueAt': dueAt.toJson(),
      'dismissed': dismissed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppointmentReminder',
      if (id != null) 'id': id,
      'appointmentId': appointmentId,
      'userId': userId,
      'message': message,
      'dueAt': dueAt.toJson(),
      'dismissed': dismissed,
    };
  }

  static AppointmentReminderInclude include() {
    return AppointmentReminderInclude._();
  }

  static AppointmentReminderIncludeList includeList({
    _is.WhereExpressionBuilder<AppointmentReminderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppointmentReminderTable>? orderBy,
    _is.OrderByListBuilder<AppointmentReminderTable>? orderByList,
    AppointmentReminderInclude? include,
  }) {
    return AppointmentReminderIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppointmentReminder.t),
      orderByList: orderByList?.call(AppointmentReminder.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppointmentReminderImpl extends AppointmentReminder {
  _AppointmentReminderImpl({
    int? id,
    required int appointmentId,
    required String userId,
    required String message,
    required DateTime dueAt,
    required bool dismissed,
  }) : super._(
         id: id,
         appointmentId: appointmentId,
         userId: userId,
         message: message,
         dueAt: dueAt,
         dismissed: dismissed,
       );

  /// Returns a shallow copy of this [AppointmentReminder]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AppointmentReminder copyWith({
    Object? id = _Undefined,
    int? appointmentId,
    String? userId,
    String? message,
    DateTime? dueAt,
    bool? dismissed,
  }) {
    return AppointmentReminder(
      id: id is int? ? id : this.id,
      appointmentId: appointmentId ?? this.appointmentId,
      userId: userId ?? this.userId,
      message: message ?? this.message,
      dueAt: dueAt ?? this.dueAt,
      dismissed: dismissed ?? this.dismissed,
    );
  }
}

class AppointmentReminderUpdateTable
    extends _is.UpdateTable<AppointmentReminderTable> {
  AppointmentReminderUpdateTable(super.table);

  _is.ColumnValue<int, int> appointmentId(int value) => _is.ColumnValue(
    table.appointmentId,
    value,
  );

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> message(String value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> dueAt(DateTime value) => _is.ColumnValue(
    table.dueAt,
    value,
  );

  _is.ColumnValue<bool, bool> dismissed(bool value) => _is.ColumnValue(
    table.dismissed,
    value,
  );
}

class AppointmentReminderTable extends _is.Table<int?> {
  AppointmentReminderTable({super.tableRelation})
    : super(tableName: 'appointment_reminder') {
    updateTable = AppointmentReminderUpdateTable(this);
    appointmentId = _is.ColumnInt(
      'appointmentId',
      this,
    );
    userId = _is.ColumnString(
      'userId',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    dueAt = _is.ColumnDateTime(
      'dueAt',
      this,
    );
    dismissed = _is.ColumnBool(
      'dismissed',
      this,
    );
  }

  late final AppointmentReminderUpdateTable updateTable;

  late final _is.ColumnInt appointmentId;

  late final _is.ColumnString userId;

  late final _is.ColumnString message;

  late final _is.ColumnDateTime dueAt;

  late final _is.ColumnBool dismissed;

  @override
  List<_is.Column> get columns => [
    id,
    appointmentId,
    userId,
    message,
    dueAt,
    dismissed,
  ];
}

class AppointmentReminderInclude extends _is.IncludeObject {
  AppointmentReminderInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AppointmentReminder.t;
}

class AppointmentReminderIncludeList extends _is.IncludeList {
  AppointmentReminderIncludeList._({
    _is.WhereExpressionBuilder<AppointmentReminderTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AppointmentReminder.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AppointmentReminder.t;
}

class AppointmentReminderRepository {
  const AppointmentReminderRepository._();

  /// Returns a list of [AppointmentReminder]s matching the given query parameters.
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
  Future<List<AppointmentReminder>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppointmentReminderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppointmentReminderTable>? orderBy,
    _is.OrderByListBuilder<AppointmentReminderTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AppointmentReminder>(
      where: where?.call(AppointmentReminder.t),
      orderBy: orderBy?.call(AppointmentReminder.t),
      orderByList: orderByList?.call(AppointmentReminder.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AppointmentReminder]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AppointmentReminder.t`.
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
  _ida.Stream<List<AppointmentReminder>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppointmentReminderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppointmentReminderTable>? orderBy,
    _is.OrderByListBuilder<AppointmentReminderTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AppointmentReminder>(
      where: where?.call(AppointmentReminder.t),
      orderBy: orderBy?.call(AppointmentReminder.t),
      orderByList: orderByList?.call(AppointmentReminder.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AppointmentReminder] matching the given query parameters.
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
  Future<AppointmentReminder?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppointmentReminderTable>? where,
    int? offset,
    _is.OrderByBuilder<AppointmentReminderTable>? orderBy,
    _is.OrderByListBuilder<AppointmentReminderTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AppointmentReminder>(
      where: where?.call(AppointmentReminder.t),
      orderBy: orderBy?.call(AppointmentReminder.t),
      orderByList: orderByList?.call(AppointmentReminder.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AppointmentReminder] by its [id] or null if no such row exists.
  Future<AppointmentReminder?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AppointmentReminder>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AppointmentReminder]s in the list and returns the inserted rows.
  ///
  /// The returned [AppointmentReminder]s will have their `id` fields set.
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
  Future<List<AppointmentReminder>> insert(
    _is.DatabaseSession session,
    List<AppointmentReminder> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AppointmentReminder>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AppointmentReminder] and returns the inserted row.
  ///
  /// The returned [AppointmentReminder] will have its `id` field set.
  Future<AppointmentReminder> insertRow(
    _is.DatabaseSession session,
    AppointmentReminder row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AppointmentReminder>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AppointmentReminder]s in the list and returns the resulting rows.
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
  /// The returned [AppointmentReminder]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppointmentReminder>> upsert(
    _is.DatabaseSession session,
    List<AppointmentReminder> rows, {
    required _is.ColumnSelections<AppointmentReminderTable> conflictColumns,
    _is.ColumnSelections<AppointmentReminderTable>? updateColumns,
    _is.WhereExpressionBuilder<AppointmentReminderTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AppointmentReminder>(
      rows,
      conflictColumns: conflictColumns(AppointmentReminder.t),
      updateColumns: updateColumns?.call(AppointmentReminder.t),
      updateWhere: updateWhere?.call(AppointmentReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AppointmentReminder] and returns the resulting row.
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
  /// The returned [AppointmentReminder] will have its `id` field set.
  Future<AppointmentReminder?> upsertRow(
    _is.DatabaseSession session,
    AppointmentReminder row, {
    required _is.ColumnSelections<AppointmentReminderTable> conflictColumns,
    _is.ColumnSelections<AppointmentReminderTable>? updateColumns,
    _is.WhereExpressionBuilder<AppointmentReminderTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AppointmentReminder>(
      row,
      conflictColumns: conflictColumns(AppointmentReminder.t),
      updateColumns: updateColumns?.call(AppointmentReminder.t),
      updateWhere: updateWhere?.call(AppointmentReminder.t),
      transaction: transaction,
    );
  }

  /// Updates all [AppointmentReminder]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppointmentReminder>> update(
    _is.DatabaseSession session,
    List<AppointmentReminder> rows, {
    _is.ColumnSelections<AppointmentReminderTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AppointmentReminder>(
      rows,
      columns: columns?.call(AppointmentReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AppointmentReminder]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AppointmentReminder> updateRow(
    _is.DatabaseSession session,
    AppointmentReminder row, {
    _is.ColumnSelections<AppointmentReminderTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AppointmentReminder>(
      row,
      columns: columns?.call(AppointmentReminder.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AppointmentReminder] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AppointmentReminder?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AppointmentReminderUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AppointmentReminder>(
      id,
      columnValues: columnValues(AppointmentReminder.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AppointmentReminder]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppointmentReminder>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AppointmentReminderUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AppointmentReminderTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppointmentReminderTable>? orderBy,
    _is.OrderByListBuilder<AppointmentReminderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AppointmentReminder>(
      columnValues: columnValues(AppointmentReminder.t.updateTable),
      where: where(AppointmentReminder.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppointmentReminder.t),
      orderByList: orderByList?.call(AppointmentReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AppointmentReminder]s in the list and returns the deleted rows.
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
  Future<List<AppointmentReminder>> delete(
    _is.DatabaseSession session,
    List<AppointmentReminder> rows, {
    _is.OrderByBuilder<AppointmentReminderTable>? orderBy,
    _is.OrderByListBuilder<AppointmentReminderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AppointmentReminder>(
      rows,
      orderBy: orderBy?.call(AppointmentReminder.t),
      orderByList: orderByList?.call(AppointmentReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AppointmentReminder].
  Future<AppointmentReminder> deleteRow(
    _is.DatabaseSession session,
    AppointmentReminder row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AppointmentReminder>(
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
  Future<List<AppointmentReminder>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppointmentReminderTable> where,
    _is.OrderByBuilder<AppointmentReminderTable>? orderBy,
    _is.OrderByListBuilder<AppointmentReminderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AppointmentReminder>(
      where: where(AppointmentReminder.t),
      orderBy: orderBy?.call(AppointmentReminder.t),
      orderByList: orderByList?.call(AppointmentReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppointmentReminderTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AppointmentReminder>(
      where: where?.call(AppointmentReminder.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AppointmentReminder] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppointmentReminderTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AppointmentReminder>(
      where: where(AppointmentReminder.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
