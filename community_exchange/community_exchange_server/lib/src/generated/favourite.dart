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

abstract class Favourite
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Favourite._({
    this.id,
    required this.userId,
    required this.listingId,
    required this.createdAt,
  });

  factory Favourite({
    int? id,
    required String userId,
    required int listingId,
    required DateTime createdAt,
  }) = _FavouriteImpl;

  factory Favourite.fromJson(Map<String, dynamic> jsonSerialization) {
    return Favourite(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      listingId: jsonSerialization['listingId'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = FavouriteTable();

  static const db = FavouriteRepository._();

  @override
  int? id;

  String userId;

  int listingId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Favourite]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Favourite copyWith({
    int? id,
    String? userId,
    int? listingId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Favourite',
      if (id != null) 'id': id,
      'userId': userId,
      'listingId': listingId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Favourite',
      if (id != null) 'id': id,
      'userId': userId,
      'listingId': listingId,
      'createdAt': createdAt.toJson(),
    };
  }

  static FavouriteInclude include() {
    return FavouriteInclude._();
  }

  static FavouriteIncludeList includeList({
    _is.WhereExpressionBuilder<FavouriteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FavouriteTable>? orderBy,
    _is.OrderByListBuilder<FavouriteTable>? orderByList,
    FavouriteInclude? include,
  }) {
    return FavouriteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FavouriteImpl extends Favourite {
  _FavouriteImpl({
    int? id,
    required String userId,
    required int listingId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         listingId: listingId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Favourite]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Favourite copyWith({
    Object? id = _Undefined,
    String? userId,
    int? listingId,
    DateTime? createdAt,
  }) {
    return Favourite(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      listingId: listingId ?? this.listingId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class FavouriteUpdateTable extends _is.UpdateTable<FavouriteTable> {
  FavouriteUpdateTable(super.table);

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> listingId(int value) => _is.ColumnValue(
    table.listingId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class FavouriteTable extends _is.Table<int?> {
  FavouriteTable({super.tableRelation}) : super(tableName: 'favourite') {
    updateTable = FavouriteUpdateTable(this);
    userId = _is.ColumnString(
      'userId',
      this,
    );
    listingId = _is.ColumnInt(
      'listingId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final FavouriteUpdateTable updateTable;

  late final _is.ColumnString userId;

  late final _is.ColumnInt listingId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    listingId,
    createdAt,
  ];
}

class FavouriteInclude extends _is.IncludeObject {
  FavouriteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Favourite.t;
}

class FavouriteIncludeList extends _is.IncludeList {
  FavouriteIncludeList._({
    _is.WhereExpressionBuilder<FavouriteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Favourite.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Favourite.t;
}

class FavouriteRepository {
  const FavouriteRepository._();

  /// Returns a list of [Favourite]s matching the given query parameters.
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
  Future<List<Favourite>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FavouriteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FavouriteTable>? orderBy,
    _is.OrderByListBuilder<FavouriteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Favourite>(
      where: where?.call(Favourite.t),
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Favourite]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Favourite.t`.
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
  _ida.Stream<List<Favourite>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FavouriteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FavouriteTable>? orderBy,
    _is.OrderByListBuilder<FavouriteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Favourite>(
      where: where?.call(Favourite.t),
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Favourite] matching the given query parameters.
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
  Future<Favourite?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FavouriteTable>? where,
    int? offset,
    _is.OrderByBuilder<FavouriteTable>? orderBy,
    _is.OrderByListBuilder<FavouriteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Favourite>(
      where: where?.call(Favourite.t),
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Favourite] by its [id] or null if no such row exists.
  Future<Favourite?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Favourite>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Favourite]s in the list and returns the inserted rows.
  ///
  /// The returned [Favourite]s will have their `id` fields set.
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
  Future<List<Favourite>> insert(
    _is.DatabaseSession session,
    List<Favourite> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Favourite>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Favourite] and returns the inserted row.
  ///
  /// The returned [Favourite] will have its `id` field set.
  Future<Favourite> insertRow(
    _is.DatabaseSession session,
    Favourite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Favourite>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Favourite]s in the list and returns the resulting rows.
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
  /// The returned [Favourite]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Favourite>> upsert(
    _is.DatabaseSession session,
    List<Favourite> rows, {
    required _is.ColumnSelections<FavouriteTable> conflictColumns,
    _is.ColumnSelections<FavouriteTable>? updateColumns,
    _is.WhereExpressionBuilder<FavouriteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Favourite>(
      rows,
      conflictColumns: conflictColumns(Favourite.t),
      updateColumns: updateColumns?.call(Favourite.t),
      updateWhere: updateWhere?.call(Favourite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Favourite] and returns the resulting row.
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
  /// The returned [Favourite] will have its `id` field set.
  Future<Favourite?> upsertRow(
    _is.DatabaseSession session,
    Favourite row, {
    required _is.ColumnSelections<FavouriteTable> conflictColumns,
    _is.ColumnSelections<FavouriteTable>? updateColumns,
    _is.WhereExpressionBuilder<FavouriteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Favourite>(
      row,
      conflictColumns: conflictColumns(Favourite.t),
      updateColumns: updateColumns?.call(Favourite.t),
      updateWhere: updateWhere?.call(Favourite.t),
      transaction: transaction,
    );
  }

  /// Updates all [Favourite]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Favourite>> update(
    _is.DatabaseSession session,
    List<Favourite> rows, {
    _is.ColumnSelections<FavouriteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Favourite>(
      rows,
      columns: columns?.call(Favourite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Favourite]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Favourite> updateRow(
    _is.DatabaseSession session,
    Favourite row, {
    _is.ColumnSelections<FavouriteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Favourite>(
      row,
      columns: columns?.call(Favourite.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Favourite] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Favourite?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FavouriteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Favourite>(
      id,
      columnValues: columnValues(Favourite.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Favourite]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Favourite>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FavouriteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FavouriteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FavouriteTable>? orderBy,
    _is.OrderByListBuilder<FavouriteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Favourite>(
      columnValues: columnValues(Favourite.t.updateTable),
      where: where(Favourite.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Favourite]s in the list and returns the deleted rows.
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
  Future<List<Favourite>> delete(
    _is.DatabaseSession session,
    List<Favourite> rows, {
    _is.OrderByBuilder<FavouriteTable>? orderBy,
    _is.OrderByListBuilder<FavouriteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Favourite>(
      rows,
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Favourite].
  Future<Favourite> deleteRow(
    _is.DatabaseSession session,
    Favourite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Favourite>(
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
  Future<List<Favourite>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FavouriteTable> where,
    _is.OrderByBuilder<FavouriteTable>? orderBy,
    _is.OrderByListBuilder<FavouriteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Favourite>(
      where: where(Favourite.t),
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FavouriteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Favourite>(
      where: where?.call(Favourite.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Favourite] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FavouriteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Favourite>(
      where: where(Favourite.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
