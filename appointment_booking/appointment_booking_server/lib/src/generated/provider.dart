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

abstract class Provider
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Provider._({
    this.id,
    required this.userId,
    required this.displayName,
    required this.specialty,
    required this.locationZone,
    required this.createdAt,
  });

  factory Provider({
    int? id,
    required String userId,
    required String displayName,
    required String specialty,
    required String locationZone,
    required DateTime createdAt,
  }) = _ProviderImpl;

  factory Provider.fromJson(Map<String, dynamic> jsonSerialization) {
    return Provider(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      specialty: jsonSerialization['specialty'] as String,
      locationZone: jsonSerialization['locationZone'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ProviderTable();

  static const db = ProviderRepository._();

  @override
  int? id;

  String userId;

  String displayName;

  String specialty;

  String locationZone;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Provider]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Provider copyWith({
    int? id,
    String? userId,
    String? displayName,
    String? specialty,
    String? locationZone,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Provider',
      if (id != null) 'id': id,
      'userId': userId,
      'displayName': displayName,
      'specialty': specialty,
      'locationZone': locationZone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Provider',
      if (id != null) 'id': id,
      'userId': userId,
      'displayName': displayName,
      'specialty': specialty,
      'locationZone': locationZone,
      'createdAt': createdAt.toJson(),
    };
  }

  static ProviderInclude include() {
    return ProviderInclude._();
  }

  static ProviderIncludeList includeList({
    _is.WhereExpressionBuilder<ProviderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProviderTable>? orderBy,
    _is.OrderByListBuilder<ProviderTable>? orderByList,
    ProviderInclude? include,
  }) {
    return ProviderIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Provider.t),
      orderByList: orderByList?.call(Provider.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProviderImpl extends Provider {
  _ProviderImpl({
    int? id,
    required String userId,
    required String displayName,
    required String specialty,
    required String locationZone,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         displayName: displayName,
         specialty: specialty,
         locationZone: locationZone,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Provider]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Provider copyWith({
    Object? id = _Undefined,
    String? userId,
    String? displayName,
    String? specialty,
    String? locationZone,
    DateTime? createdAt,
  }) {
    return Provider(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      specialty: specialty ?? this.specialty,
      locationZone: locationZone ?? this.locationZone,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ProviderUpdateTable extends _is.UpdateTable<ProviderTable> {
  ProviderUpdateTable(super.table);

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<String, String> specialty(String value) => _is.ColumnValue(
    table.specialty,
    value,
  );

  _is.ColumnValue<String, String> locationZone(String value) => _is.ColumnValue(
    table.locationZone,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ProviderTable extends _is.Table<int?> {
  ProviderTable({super.tableRelation}) : super(tableName: 'provider') {
    updateTable = ProviderUpdateTable(this);
    userId = _is.ColumnString(
      'userId',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    specialty = _is.ColumnString(
      'specialty',
      this,
    );
    locationZone = _is.ColumnString(
      'locationZone',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ProviderUpdateTable updateTable;

  late final _is.ColumnString userId;

  late final _is.ColumnString displayName;

  late final _is.ColumnString specialty;

  late final _is.ColumnString locationZone;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    displayName,
    specialty,
    locationZone,
    createdAt,
  ];
}

class ProviderInclude extends _is.IncludeObject {
  ProviderInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Provider.t;
}

class ProviderIncludeList extends _is.IncludeList {
  ProviderIncludeList._({
    _is.WhereExpressionBuilder<ProviderTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Provider.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Provider.t;
}

class ProviderRepository {
  const ProviderRepository._();

  /// Returns a list of [Provider]s matching the given query parameters.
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
  Future<List<Provider>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProviderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProviderTable>? orderBy,
    _is.OrderByListBuilder<ProviderTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Provider>(
      where: where?.call(Provider.t),
      orderBy: orderBy?.call(Provider.t),
      orderByList: orderByList?.call(Provider.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Provider]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Provider.t`.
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
  _ida.Stream<List<Provider>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProviderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProviderTable>? orderBy,
    _is.OrderByListBuilder<ProviderTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Provider>(
      where: where?.call(Provider.t),
      orderBy: orderBy?.call(Provider.t),
      orderByList: orderByList?.call(Provider.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Provider] matching the given query parameters.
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
  Future<Provider?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProviderTable>? where,
    int? offset,
    _is.OrderByBuilder<ProviderTable>? orderBy,
    _is.OrderByListBuilder<ProviderTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Provider>(
      where: where?.call(Provider.t),
      orderBy: orderBy?.call(Provider.t),
      orderByList: orderByList?.call(Provider.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Provider] by its [id] or null if no such row exists.
  Future<Provider?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Provider>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Provider]s in the list and returns the inserted rows.
  ///
  /// The returned [Provider]s will have their `id` fields set.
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
  Future<List<Provider>> insert(
    _is.DatabaseSession session,
    List<Provider> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Provider>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Provider] and returns the inserted row.
  ///
  /// The returned [Provider] will have its `id` field set.
  Future<Provider> insertRow(
    _is.DatabaseSession session,
    Provider row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Provider>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Provider]s in the list and returns the resulting rows.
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
  /// The returned [Provider]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Provider>> upsert(
    _is.DatabaseSession session,
    List<Provider> rows, {
    required _is.ColumnSelections<ProviderTable> conflictColumns,
    _is.ColumnSelections<ProviderTable>? updateColumns,
    _is.WhereExpressionBuilder<ProviderTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Provider>(
      rows,
      conflictColumns: conflictColumns(Provider.t),
      updateColumns: updateColumns?.call(Provider.t),
      updateWhere: updateWhere?.call(Provider.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Provider] and returns the resulting row.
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
  /// The returned [Provider] will have its `id` field set.
  Future<Provider?> upsertRow(
    _is.DatabaseSession session,
    Provider row, {
    required _is.ColumnSelections<ProviderTable> conflictColumns,
    _is.ColumnSelections<ProviderTable>? updateColumns,
    _is.WhereExpressionBuilder<ProviderTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Provider>(
      row,
      conflictColumns: conflictColumns(Provider.t),
      updateColumns: updateColumns?.call(Provider.t),
      updateWhere: updateWhere?.call(Provider.t),
      transaction: transaction,
    );
  }

  /// Updates all [Provider]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Provider>> update(
    _is.DatabaseSession session,
    List<Provider> rows, {
    _is.ColumnSelections<ProviderTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Provider>(
      rows,
      columns: columns?.call(Provider.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Provider]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Provider> updateRow(
    _is.DatabaseSession session,
    Provider row, {
    _is.ColumnSelections<ProviderTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Provider>(
      row,
      columns: columns?.call(Provider.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Provider] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Provider?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ProviderUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Provider>(
      id,
      columnValues: columnValues(Provider.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Provider]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Provider>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ProviderUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ProviderTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ProviderTable>? orderBy,
    _is.OrderByListBuilder<ProviderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Provider>(
      columnValues: columnValues(Provider.t.updateTable),
      where: where(Provider.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Provider.t),
      orderByList: orderByList?.call(Provider.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Provider]s in the list and returns the deleted rows.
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
  Future<List<Provider>> delete(
    _is.DatabaseSession session,
    List<Provider> rows, {
    _is.OrderByBuilder<ProviderTable>? orderBy,
    _is.OrderByListBuilder<ProviderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Provider>(
      rows,
      orderBy: orderBy?.call(Provider.t),
      orderByList: orderByList?.call(Provider.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Provider].
  Future<Provider> deleteRow(
    _is.DatabaseSession session,
    Provider row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Provider>(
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
  Future<List<Provider>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProviderTable> where,
    _is.OrderByBuilder<ProviderTable>? orderBy,
    _is.OrderByListBuilder<ProviderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Provider>(
      where: where(Provider.t),
      orderBy: orderBy?.call(Provider.t),
      orderByList: orderByList?.call(Provider.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ProviderTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Provider>(
      where: where?.call(Provider.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Provider] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ProviderTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Provider>(
      where: where(Provider.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
