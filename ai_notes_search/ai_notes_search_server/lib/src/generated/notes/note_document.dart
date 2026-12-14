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

abstract class NoteDocument
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NoteDocument._({
    this.id,
    required this.ownerId,
    required this.title,
    required this.sourceType,
    required this.rawText,
    required this.chunkCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NoteDocument({
    int? id,
    required _is.UuidValue ownerId,
    required String title,
    required String sourceType,
    required String rawText,
    required int chunkCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _NoteDocumentImpl;

  factory NoteDocument.fromJson(Map<String, dynamic> jsonSerialization) {
    return NoteDocument(
      id: jsonSerialization['id'] as int?,
      ownerId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      title: jsonSerialization['title'] as String,
      sourceType: jsonSerialization['sourceType'] as String,
      rawText: jsonSerialization['rawText'] as String,
      chunkCount: jsonSerialization['chunkCount'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = NoteDocumentTable();

  static const db = NoteDocumentRepository._();

  @override
  int? id;

  _is.UuidValue ownerId;

  String title;

  String sourceType;

  String rawText;

  int chunkCount;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NoteDocument]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NoteDocument copyWith({
    int? id,
    _is.UuidValue? ownerId,
    String? title,
    String? sourceType,
    String? rawText,
    int? chunkCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NoteDocument',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'title': title,
      'sourceType': sourceType,
      'rawText': rawText,
      'chunkCount': chunkCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NoteDocument',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'title': title,
      'sourceType': sourceType,
      'rawText': rawText,
      'chunkCount': chunkCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static NoteDocumentInclude include() {
    return NoteDocumentInclude._();
  }

  static NoteDocumentIncludeList includeList({
    _is.WhereExpressionBuilder<NoteDocumentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoteDocumentTable>? orderBy,
    _is.OrderByListBuilder<NoteDocumentTable>? orderByList,
    NoteDocumentInclude? include,
  }) {
    return NoteDocumentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NoteDocument.t),
      orderByList: orderByList?.call(NoteDocument.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NoteDocumentImpl extends NoteDocument {
  _NoteDocumentImpl({
    int? id,
    required _is.UuidValue ownerId,
    required String title,
    required String sourceType,
    required String rawText,
    required int chunkCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         title: title,
         sourceType: sourceType,
         rawText: rawText,
         chunkCount: chunkCount,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [NoteDocument]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NoteDocument copyWith({
    Object? id = _Undefined,
    _is.UuidValue? ownerId,
    String? title,
    String? sourceType,
    String? rawText,
    int? chunkCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NoteDocument(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      sourceType: sourceType ?? this.sourceType,
      rawText: rawText ?? this.rawText,
      chunkCount: chunkCount ?? this.chunkCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class NoteDocumentUpdateTable extends _is.UpdateTable<NoteDocumentTable> {
  NoteDocumentUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.ownerId,
        value,
      );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> sourceType(String value) => _is.ColumnValue(
    table.sourceType,
    value,
  );

  _is.ColumnValue<String, String> rawText(String value) => _is.ColumnValue(
    table.rawText,
    value,
  );

  _is.ColumnValue<int, int> chunkCount(int value) => _is.ColumnValue(
    table.chunkCount,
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

class NoteDocumentTable extends _is.Table<int?> {
  NoteDocumentTable({super.tableRelation}) : super(tableName: 'note_document') {
    updateTable = NoteDocumentUpdateTable(this);
    ownerId = _is.ColumnUuid(
      'ownerId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    sourceType = _is.ColumnString(
      'sourceType',
      this,
    );
    rawText = _is.ColumnString(
      'rawText',
      this,
    );
    chunkCount = _is.ColumnInt(
      'chunkCount',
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

  late final NoteDocumentUpdateTable updateTable;

  late final _is.ColumnUuid ownerId;

  late final _is.ColumnString title;

  late final _is.ColumnString sourceType;

  late final _is.ColumnString rawText;

  late final _is.ColumnInt chunkCount;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    title,
    sourceType,
    rawText,
    chunkCount,
    createdAt,
    updatedAt,
  ];
}

class NoteDocumentInclude extends _is.IncludeObject {
  NoteDocumentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NoteDocument.t;
}

class NoteDocumentIncludeList extends _is.IncludeList {
  NoteDocumentIncludeList._({
    _is.WhereExpressionBuilder<NoteDocumentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NoteDocument.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NoteDocument.t;
}

class NoteDocumentRepository {
  const NoteDocumentRepository._();

  /// Returns a list of [NoteDocument]s matching the given query parameters.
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
  Future<List<NoteDocument>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoteDocumentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoteDocumentTable>? orderBy,
    _is.OrderByListBuilder<NoteDocumentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NoteDocument>(
      where: where?.call(NoteDocument.t),
      orderBy: orderBy?.call(NoteDocument.t),
      orderByList: orderByList?.call(NoteDocument.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NoteDocument]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NoteDocument.t`.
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
  _ida.Stream<List<NoteDocument>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoteDocumentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoteDocumentTable>? orderBy,
    _is.OrderByListBuilder<NoteDocumentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NoteDocument>(
      where: where?.call(NoteDocument.t),
      orderBy: orderBy?.call(NoteDocument.t),
      orderByList: orderByList?.call(NoteDocument.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NoteDocument] matching the given query parameters.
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
  Future<NoteDocument?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoteDocumentTable>? where,
    int? offset,
    _is.OrderByBuilder<NoteDocumentTable>? orderBy,
    _is.OrderByListBuilder<NoteDocumentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NoteDocument>(
      where: where?.call(NoteDocument.t),
      orderBy: orderBy?.call(NoteDocument.t),
      orderByList: orderByList?.call(NoteDocument.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NoteDocument] by its [id] or null if no such row exists.
  Future<NoteDocument?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NoteDocument>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NoteDocument]s in the list and returns the inserted rows.
  ///
  /// The returned [NoteDocument]s will have their `id` fields set.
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
  Future<List<NoteDocument>> insert(
    _is.DatabaseSession session,
    List<NoteDocument> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NoteDocument>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NoteDocument] and returns the inserted row.
  ///
  /// The returned [NoteDocument] will have its `id` field set.
  Future<NoteDocument> insertRow(
    _is.DatabaseSession session,
    NoteDocument row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NoteDocument>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NoteDocument]s in the list and returns the resulting rows.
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
  /// The returned [NoteDocument]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoteDocument>> upsert(
    _is.DatabaseSession session,
    List<NoteDocument> rows, {
    required _is.ColumnSelections<NoteDocumentTable> conflictColumns,
    _is.ColumnSelections<NoteDocumentTable>? updateColumns,
    _is.WhereExpressionBuilder<NoteDocumentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NoteDocument>(
      rows,
      conflictColumns: conflictColumns(NoteDocument.t),
      updateColumns: updateColumns?.call(NoteDocument.t),
      updateWhere: updateWhere?.call(NoteDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NoteDocument] and returns the resulting row.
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
  /// The returned [NoteDocument] will have its `id` field set.
  Future<NoteDocument?> upsertRow(
    _is.DatabaseSession session,
    NoteDocument row, {
    required _is.ColumnSelections<NoteDocumentTable> conflictColumns,
    _is.ColumnSelections<NoteDocumentTable>? updateColumns,
    _is.WhereExpressionBuilder<NoteDocumentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NoteDocument>(
      row,
      conflictColumns: conflictColumns(NoteDocument.t),
      updateColumns: updateColumns?.call(NoteDocument.t),
      updateWhere: updateWhere?.call(NoteDocument.t),
      transaction: transaction,
    );
  }

  /// Updates all [NoteDocument]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoteDocument>> update(
    _is.DatabaseSession session,
    List<NoteDocument> rows, {
    _is.ColumnSelections<NoteDocumentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NoteDocument>(
      rows,
      columns: columns?.call(NoteDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NoteDocument]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NoteDocument> updateRow(
    _is.DatabaseSession session,
    NoteDocument row, {
    _is.ColumnSelections<NoteDocumentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NoteDocument>(
      row,
      columns: columns?.call(NoteDocument.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NoteDocument] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NoteDocument?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NoteDocumentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NoteDocument>(
      id,
      columnValues: columnValues(NoteDocument.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NoteDocument]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoteDocument>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NoteDocumentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NoteDocumentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoteDocumentTable>? orderBy,
    _is.OrderByListBuilder<NoteDocumentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NoteDocument>(
      columnValues: columnValues(NoteDocument.t.updateTable),
      where: where(NoteDocument.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NoteDocument.t),
      orderByList: orderByList?.call(NoteDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NoteDocument]s in the list and returns the deleted rows.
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
  Future<List<NoteDocument>> delete(
    _is.DatabaseSession session,
    List<NoteDocument> rows, {
    _is.OrderByBuilder<NoteDocumentTable>? orderBy,
    _is.OrderByListBuilder<NoteDocumentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NoteDocument>(
      rows,
      orderBy: orderBy?.call(NoteDocument.t),
      orderByList: orderByList?.call(NoteDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NoteDocument].
  Future<NoteDocument> deleteRow(
    _is.DatabaseSession session,
    NoteDocument row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NoteDocument>(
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
  Future<List<NoteDocument>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NoteDocumentTable> where,
    _is.OrderByBuilder<NoteDocumentTable>? orderBy,
    _is.OrderByListBuilder<NoteDocumentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NoteDocument>(
      where: where(NoteDocument.t),
      orderBy: orderBy?.call(NoteDocument.t),
      orderByList: orderByList?.call(NoteDocument.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoteDocumentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NoteDocument>(
      where: where?.call(NoteDocument.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NoteDocument] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NoteDocumentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NoteDocument>(
      where: where(NoteDocument.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
