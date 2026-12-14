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

abstract class NoteChunk
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NoteChunk._({
    this.id,
    required this.documentId,
    required this.ownerId,
    required this.chunkIndex,
    required this.content,
    required this.embeddingJson,
    required this.tokenCount,
  });

  factory NoteChunk({
    int? id,
    required int documentId,
    required _is.UuidValue ownerId,
    required int chunkIndex,
    required String content,
    required String embeddingJson,
    required int tokenCount,
  }) = _NoteChunkImpl;

  factory NoteChunk.fromJson(Map<String, dynamic> jsonSerialization) {
    return NoteChunk(
      id: jsonSerialization['id'] as int?,
      documentId: jsonSerialization['documentId'] as int,
      ownerId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      chunkIndex: jsonSerialization['chunkIndex'] as int,
      content: jsonSerialization['content'] as String,
      embeddingJson: jsonSerialization['embeddingJson'] as String,
      tokenCount: jsonSerialization['tokenCount'] as int,
    );
  }

  static final t = NoteChunkTable();

  static const db = NoteChunkRepository._();

  @override
  int? id;

  int documentId;

  _is.UuidValue ownerId;

  int chunkIndex;

  String content;

  String embeddingJson;

  int tokenCount;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NoteChunk]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NoteChunk copyWith({
    int? id,
    int? documentId,
    _is.UuidValue? ownerId,
    int? chunkIndex,
    String? content,
    String? embeddingJson,
    int? tokenCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NoteChunk',
      if (id != null) 'id': id,
      'documentId': documentId,
      'ownerId': ownerId.toJson(),
      'chunkIndex': chunkIndex,
      'content': content,
      'embeddingJson': embeddingJson,
      'tokenCount': tokenCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NoteChunk',
      if (id != null) 'id': id,
      'documentId': documentId,
      'ownerId': ownerId.toJson(),
      'chunkIndex': chunkIndex,
      'content': content,
      'embeddingJson': embeddingJson,
      'tokenCount': tokenCount,
    };
  }

  static NoteChunkInclude include() {
    return NoteChunkInclude._();
  }

  static NoteChunkIncludeList includeList({
    _is.WhereExpressionBuilder<NoteChunkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoteChunkTable>? orderBy,
    _is.OrderByListBuilder<NoteChunkTable>? orderByList,
    NoteChunkInclude? include,
  }) {
    return NoteChunkIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NoteChunk.t),
      orderByList: orderByList?.call(NoteChunk.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NoteChunkImpl extends NoteChunk {
  _NoteChunkImpl({
    int? id,
    required int documentId,
    required _is.UuidValue ownerId,
    required int chunkIndex,
    required String content,
    required String embeddingJson,
    required int tokenCount,
  }) : super._(
         id: id,
         documentId: documentId,
         ownerId: ownerId,
         chunkIndex: chunkIndex,
         content: content,
         embeddingJson: embeddingJson,
         tokenCount: tokenCount,
       );

  /// Returns a shallow copy of this [NoteChunk]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NoteChunk copyWith({
    Object? id = _Undefined,
    int? documentId,
    _is.UuidValue? ownerId,
    int? chunkIndex,
    String? content,
    String? embeddingJson,
    int? tokenCount,
  }) {
    return NoteChunk(
      id: id is int? ? id : this.id,
      documentId: documentId ?? this.documentId,
      ownerId: ownerId ?? this.ownerId,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      content: content ?? this.content,
      embeddingJson: embeddingJson ?? this.embeddingJson,
      tokenCount: tokenCount ?? this.tokenCount,
    );
  }
}

class NoteChunkUpdateTable extends _is.UpdateTable<NoteChunkTable> {
  NoteChunkUpdateTable(super.table);

  _is.ColumnValue<int, int> documentId(int value) => _is.ColumnValue(
    table.documentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.ownerId,
        value,
      );

  _is.ColumnValue<int, int> chunkIndex(int value) => _is.ColumnValue(
    table.chunkIndex,
    value,
  );

  _is.ColumnValue<String, String> content(String value) => _is.ColumnValue(
    table.content,
    value,
  );

  _is.ColumnValue<String, String> embeddingJson(String value) =>
      _is.ColumnValue(
        table.embeddingJson,
        value,
      );

  _is.ColumnValue<int, int> tokenCount(int value) => _is.ColumnValue(
    table.tokenCount,
    value,
  );
}

class NoteChunkTable extends _is.Table<int?> {
  NoteChunkTable({super.tableRelation}) : super(tableName: 'note_chunk') {
    updateTable = NoteChunkUpdateTable(this);
    documentId = _is.ColumnInt(
      'documentId',
      this,
    );
    ownerId = _is.ColumnUuid(
      'ownerId',
      this,
    );
    chunkIndex = _is.ColumnInt(
      'chunkIndex',
      this,
    );
    content = _is.ColumnString(
      'content',
      this,
    );
    embeddingJson = _is.ColumnString(
      'embeddingJson',
      this,
    );
    tokenCount = _is.ColumnInt(
      'tokenCount',
      this,
    );
  }

  late final NoteChunkUpdateTable updateTable;

  late final _is.ColumnInt documentId;

  late final _is.ColumnUuid ownerId;

  late final _is.ColumnInt chunkIndex;

  late final _is.ColumnString content;

  late final _is.ColumnString embeddingJson;

  late final _is.ColumnInt tokenCount;

  @override
  List<_is.Column> get columns => [
    id,
    documentId,
    ownerId,
    chunkIndex,
    content,
    embeddingJson,
    tokenCount,
  ];
}

class NoteChunkInclude extends _is.IncludeObject {
  NoteChunkInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NoteChunk.t;
}

class NoteChunkIncludeList extends _is.IncludeList {
  NoteChunkIncludeList._({
    _is.WhereExpressionBuilder<NoteChunkTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NoteChunk.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NoteChunk.t;
}

class NoteChunkRepository {
  const NoteChunkRepository._();

  /// Returns a list of [NoteChunk]s matching the given query parameters.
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
  Future<List<NoteChunk>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoteChunkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoteChunkTable>? orderBy,
    _is.OrderByListBuilder<NoteChunkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NoteChunk>(
      where: where?.call(NoteChunk.t),
      orderBy: orderBy?.call(NoteChunk.t),
      orderByList: orderByList?.call(NoteChunk.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NoteChunk]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NoteChunk.t`.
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
  _ida.Stream<List<NoteChunk>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoteChunkTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoteChunkTable>? orderBy,
    _is.OrderByListBuilder<NoteChunkTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NoteChunk>(
      where: where?.call(NoteChunk.t),
      orderBy: orderBy?.call(NoteChunk.t),
      orderByList: orderByList?.call(NoteChunk.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NoteChunk] matching the given query parameters.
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
  Future<NoteChunk?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoteChunkTable>? where,
    int? offset,
    _is.OrderByBuilder<NoteChunkTable>? orderBy,
    _is.OrderByListBuilder<NoteChunkTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NoteChunk>(
      where: where?.call(NoteChunk.t),
      orderBy: orderBy?.call(NoteChunk.t),
      orderByList: orderByList?.call(NoteChunk.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NoteChunk] by its [id] or null if no such row exists.
  Future<NoteChunk?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NoteChunk>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NoteChunk]s in the list and returns the inserted rows.
  ///
  /// The returned [NoteChunk]s will have their `id` fields set.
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
  Future<List<NoteChunk>> insert(
    _is.DatabaseSession session,
    List<NoteChunk> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NoteChunk>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NoteChunk] and returns the inserted row.
  ///
  /// The returned [NoteChunk] will have its `id` field set.
  Future<NoteChunk> insertRow(
    _is.DatabaseSession session,
    NoteChunk row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NoteChunk>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NoteChunk]s in the list and returns the resulting rows.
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
  /// The returned [NoteChunk]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoteChunk>> upsert(
    _is.DatabaseSession session,
    List<NoteChunk> rows, {
    required _is.ColumnSelections<NoteChunkTable> conflictColumns,
    _is.ColumnSelections<NoteChunkTable>? updateColumns,
    _is.WhereExpressionBuilder<NoteChunkTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NoteChunk>(
      rows,
      conflictColumns: conflictColumns(NoteChunk.t),
      updateColumns: updateColumns?.call(NoteChunk.t),
      updateWhere: updateWhere?.call(NoteChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NoteChunk] and returns the resulting row.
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
  /// The returned [NoteChunk] will have its `id` field set.
  Future<NoteChunk?> upsertRow(
    _is.DatabaseSession session,
    NoteChunk row, {
    required _is.ColumnSelections<NoteChunkTable> conflictColumns,
    _is.ColumnSelections<NoteChunkTable>? updateColumns,
    _is.WhereExpressionBuilder<NoteChunkTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NoteChunk>(
      row,
      conflictColumns: conflictColumns(NoteChunk.t),
      updateColumns: updateColumns?.call(NoteChunk.t),
      updateWhere: updateWhere?.call(NoteChunk.t),
      transaction: transaction,
    );
  }

  /// Updates all [NoteChunk]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoteChunk>> update(
    _is.DatabaseSession session,
    List<NoteChunk> rows, {
    _is.ColumnSelections<NoteChunkTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NoteChunk>(
      rows,
      columns: columns?.call(NoteChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NoteChunk]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NoteChunk> updateRow(
    _is.DatabaseSession session,
    NoteChunk row, {
    _is.ColumnSelections<NoteChunkTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NoteChunk>(
      row,
      columns: columns?.call(NoteChunk.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NoteChunk] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NoteChunk?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NoteChunkUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NoteChunk>(
      id,
      columnValues: columnValues(NoteChunk.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NoteChunk]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NoteChunk>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NoteChunkUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NoteChunkTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NoteChunkTable>? orderBy,
    _is.OrderByListBuilder<NoteChunkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NoteChunk>(
      columnValues: columnValues(NoteChunk.t.updateTable),
      where: where(NoteChunk.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NoteChunk.t),
      orderByList: orderByList?.call(NoteChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NoteChunk]s in the list and returns the deleted rows.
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
  Future<List<NoteChunk>> delete(
    _is.DatabaseSession session,
    List<NoteChunk> rows, {
    _is.OrderByBuilder<NoteChunkTable>? orderBy,
    _is.OrderByListBuilder<NoteChunkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NoteChunk>(
      rows,
      orderBy: orderBy?.call(NoteChunk.t),
      orderByList: orderByList?.call(NoteChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NoteChunk].
  Future<NoteChunk> deleteRow(
    _is.DatabaseSession session,
    NoteChunk row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NoteChunk>(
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
  Future<List<NoteChunk>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NoteChunkTable> where,
    _is.OrderByBuilder<NoteChunkTable>? orderBy,
    _is.OrderByListBuilder<NoteChunkTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NoteChunk>(
      where: where(NoteChunk.t),
      orderBy: orderBy?.call(NoteChunk.t),
      orderByList: orderByList?.call(NoteChunk.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NoteChunkTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NoteChunk>(
      where: where?.call(NoteChunk.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NoteChunk] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NoteChunkTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NoteChunk>(
      where: where(NoteChunk.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
