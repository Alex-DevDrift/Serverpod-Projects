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

abstract class ShortLink
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ShortLink._({
    this.id,
    required this.slug,
    required this.targetUrl,
    required this.ownerId,
    required this.isActive,
    required this.createdAt,
  });

  factory ShortLink({
    int? id,
    required String slug,
    required String targetUrl,
    required String ownerId,
    required bool isActive,
    required DateTime createdAt,
  }) = _ShortLinkImpl;

  factory ShortLink.fromJson(Map<String, dynamic> jsonSerialization) {
    return ShortLink(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      targetUrl: jsonSerialization['targetUrl'] as String,
      ownerId: jsonSerialization['ownerId'] as String,
      isActive: _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ShortLinkTable();

  static const db = ShortLinkRepository._();

  @override
  int? id;

  String slug;

  String targetUrl;

  String ownerId;

  bool isActive;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ShortLink]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ShortLink copyWith({
    int? id,
    String? slug,
    String? targetUrl,
    String? ownerId,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ShortLink',
      if (id != null) 'id': id,
      'slug': slug,
      'targetUrl': targetUrl,
      'ownerId': ownerId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ShortLink',
      if (id != null) 'id': id,
      'slug': slug,
      'targetUrl': targetUrl,
      'ownerId': ownerId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  static ShortLinkInclude include() {
    return ShortLinkInclude._();
  }

  static ShortLinkIncludeList includeList({
    _is.WhereExpressionBuilder<ShortLinkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShortLinkTable>? orderBy,
    _is.OrderByListBuilder<ShortLinkTable>? orderByList,
    ShortLinkInclude? include,
  }) {
    return ShortLinkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ShortLink.t),
      orderByList: orderByList?.call(ShortLink.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ShortLinkImpl extends ShortLink {
  _ShortLinkImpl({
    int? id,
    required String slug,
    required String targetUrl,
    required String ownerId,
    required bool isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         slug: slug,
         targetUrl: targetUrl,
         ownerId: ownerId,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ShortLink]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ShortLink copyWith({
    Object? id = _Undefined,
    String? slug,
    String? targetUrl,
    String? ownerId,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return ShortLink(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      targetUrl: targetUrl ?? this.targetUrl,
      ownerId: ownerId ?? this.ownerId,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ShortLinkUpdateTable extends _is.UpdateTable<ShortLinkTable> {
  ShortLinkUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> targetUrl(String value) => _is.ColumnValue(
    table.targetUrl,
    value,
  );

  _is.ColumnValue<String, String> ownerId(String value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ShortLinkTable extends _is.Table<int?> {
  ShortLinkTable({super.tableRelation}) : super(tableName: 'short_link') {
    updateTable = ShortLinkUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
    targetUrl = _is.ColumnString(
      'targetUrl',
      this,
    );
    ownerId = _is.ColumnString(
      'ownerId',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ShortLinkUpdateTable updateTable;

  late final _is.ColumnString slug;

  late final _is.ColumnString targetUrl;

  late final _is.ColumnString ownerId;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    targetUrl,
    ownerId,
    isActive,
    createdAt,
  ];
}

class ShortLinkInclude extends _is.IncludeObject {
  ShortLinkInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ShortLink.t;
}

class ShortLinkIncludeList extends _is.IncludeList {
  ShortLinkIncludeList._({
    _is.WhereExpressionBuilder<ShortLinkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ShortLink.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ShortLink.t;
}

class ShortLinkRepository {
  const ShortLinkRepository._();

  /// Returns a list of [ShortLink]s matching the given query parameters.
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
  Future<List<ShortLink>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShortLinkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShortLinkTable>? orderBy,
    _is.OrderByListBuilder<ShortLinkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ShortLink>(
      where: where?.call(ShortLink.t),
      orderBy: orderBy?.call(ShortLink.t),
      orderByList: orderByList?.call(ShortLink.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ShortLink]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ShortLink.t`.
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
  _ida.Stream<List<ShortLink>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShortLinkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShortLinkTable>? orderBy,
    _is.OrderByListBuilder<ShortLinkTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ShortLink>(
      where: where?.call(ShortLink.t),
      orderBy: orderBy?.call(ShortLink.t),
      orderByList: orderByList?.call(ShortLink.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ShortLink] matching the given query parameters.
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
  Future<ShortLink?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShortLinkTable>? where,
    int? offset,
    _is.OrderByBuilder<ShortLinkTable>? orderBy,
    _is.OrderByListBuilder<ShortLinkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ShortLink>(
      where: where?.call(ShortLink.t),
      orderBy: orderBy?.call(ShortLink.t),
      orderByList: orderByList?.call(ShortLink.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ShortLink] by its [id] or null if no such row exists.
  Future<ShortLink?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ShortLink>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ShortLink]s in the list and returns the inserted rows.
  ///
  /// The returned [ShortLink]s will have their `id` fields set.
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
  Future<List<ShortLink>> insert(
    _is.DatabaseSession session,
    List<ShortLink> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ShortLink>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ShortLink] and returns the inserted row.
  ///
  /// The returned [ShortLink] will have its `id` field set.
  Future<ShortLink> insertRow(
    _is.DatabaseSession session,
    ShortLink row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ShortLink>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ShortLink]s in the list and returns the resulting rows.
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
  /// The returned [ShortLink]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShortLink>> upsert(
    _is.DatabaseSession session,
    List<ShortLink> rows, {
    required _is.ColumnSelections<ShortLinkTable> conflictColumns,
    _is.ColumnSelections<ShortLinkTable>? updateColumns,
    _is.WhereExpressionBuilder<ShortLinkTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ShortLink>(
      rows,
      conflictColumns: conflictColumns(ShortLink.t),
      updateColumns: updateColumns?.call(ShortLink.t),
      updateWhere: updateWhere?.call(ShortLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ShortLink] and returns the resulting row.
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
  /// The returned [ShortLink] will have its `id` field set.
  Future<ShortLink?> upsertRow(
    _is.DatabaseSession session,
    ShortLink row, {
    required _is.ColumnSelections<ShortLinkTable> conflictColumns,
    _is.ColumnSelections<ShortLinkTable>? updateColumns,
    _is.WhereExpressionBuilder<ShortLinkTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ShortLink>(
      row,
      conflictColumns: conflictColumns(ShortLink.t),
      updateColumns: updateColumns?.call(ShortLink.t),
      updateWhere: updateWhere?.call(ShortLink.t),
      transaction: transaction,
    );
  }

  /// Updates all [ShortLink]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShortLink>> update(
    _is.DatabaseSession session,
    List<ShortLink> rows, {
    _is.ColumnSelections<ShortLinkTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ShortLink>(
      rows,
      columns: columns?.call(ShortLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ShortLink]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ShortLink> updateRow(
    _is.DatabaseSession session,
    ShortLink row, {
    _is.ColumnSelections<ShortLinkTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ShortLink>(
      row,
      columns: columns?.call(ShortLink.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ShortLink] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ShortLink?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ShortLinkUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ShortLink>(
      id,
      columnValues: columnValues(ShortLink.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ShortLink]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShortLink>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ShortLinkUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ShortLinkTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShortLinkTable>? orderBy,
    _is.OrderByListBuilder<ShortLinkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ShortLink>(
      columnValues: columnValues(ShortLink.t.updateTable),
      where: where(ShortLink.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ShortLink.t),
      orderByList: orderByList?.call(ShortLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ShortLink]s in the list and returns the deleted rows.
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
  Future<List<ShortLink>> delete(
    _is.DatabaseSession session,
    List<ShortLink> rows, {
    _is.OrderByBuilder<ShortLinkTable>? orderBy,
    _is.OrderByListBuilder<ShortLinkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ShortLink>(
      rows,
      orderBy: orderBy?.call(ShortLink.t),
      orderByList: orderByList?.call(ShortLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ShortLink].
  Future<ShortLink> deleteRow(
    _is.DatabaseSession session,
    ShortLink row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ShortLink>(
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
  Future<List<ShortLink>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ShortLinkTable> where,
    _is.OrderByBuilder<ShortLinkTable>? orderBy,
    _is.OrderByListBuilder<ShortLinkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ShortLink>(
      where: where(ShortLink.t),
      orderBy: orderBy?.call(ShortLink.t),
      orderByList: orderByList?.call(ShortLink.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShortLinkTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ShortLink>(
      where: where?.call(ShortLink.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ShortLink] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ShortLinkTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ShortLink>(
      where: where(ShortLink.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
