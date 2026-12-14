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
import 'dart:typed_data' as _idt;
import 'package:serverpod/serverpod.dart' as _is;

abstract class ResumeFile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ResumeFile._({
    this.id,
    required this.applicationId,
    required this.candidateId,
    required this.employerId,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.bytes,
    required this.createdAt,
  });

  factory ResumeFile({
    int? id,
    required int applicationId,
    required String candidateId,
    required String employerId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required DateTime createdAt,
  }) = _ResumeFileImpl;

  factory ResumeFile.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResumeFile(
      id: jsonSerialization['id'] as int?,
      applicationId: jsonSerialization['applicationId'] as int,
      candidateId: jsonSerialization['candidateId'] as String,
      employerId: jsonSerialization['employerId'] as String,
      fileName: jsonSerialization['fileName'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      bytes: _is.ByteDataJsonExtension.fromJson(jsonSerialization['bytes']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ResumeFileTable();

  static const db = ResumeFileRepository._();

  @override
  int? id;

  int applicationId;

  String candidateId;

  String employerId;

  String fileName;

  String mimeType;

  int sizeBytes;

  _idt.ByteData bytes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ResumeFile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ResumeFile copyWith({
    int? id,
    int? applicationId,
    String? candidateId,
    String? employerId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResumeFile',
      if (id != null) 'id': id,
      'applicationId': applicationId,
      'candidateId': candidateId,
      'employerId': employerId,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'bytes': bytes.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResumeFile',
      if (id != null) 'id': id,
      'applicationId': applicationId,
      'candidateId': candidateId,
      'employerId': employerId,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'bytes': bytes.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static ResumeFileInclude include() {
    return ResumeFileInclude._();
  }

  static ResumeFileIncludeList includeList({
    _is.WhereExpressionBuilder<ResumeFileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeFileTable>? orderBy,
    _is.OrderByListBuilder<ResumeFileTable>? orderByList,
    ResumeFileInclude? include,
  }) {
    return ResumeFileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResumeFile.t),
      orderByList: orderByList?.call(ResumeFile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ResumeFileImpl extends ResumeFile {
  _ResumeFileImpl({
    int? id,
    required int applicationId,
    required String candidateId,
    required String employerId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         applicationId: applicationId,
         candidateId: candidateId,
         employerId: employerId,
         fileName: fileName,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         bytes: bytes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ResumeFile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ResumeFile copyWith({
    Object? id = _Undefined,
    int? applicationId,
    String? candidateId,
    String? employerId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    DateTime? createdAt,
  }) {
    return ResumeFile(
      id: id is int? ? id : this.id,
      applicationId: applicationId ?? this.applicationId,
      candidateId: candidateId ?? this.candidateId,
      employerId: employerId ?? this.employerId,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      bytes: bytes ?? this.bytes.clone(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ResumeFileUpdateTable extends _is.UpdateTable<ResumeFileTable> {
  ResumeFileUpdateTable(super.table);

  _is.ColumnValue<int, int> applicationId(int value) => _is.ColumnValue(
    table.applicationId,
    value,
  );

  _is.ColumnValue<String, String> candidateId(String value) => _is.ColumnValue(
    table.candidateId,
    value,
  );

  _is.ColumnValue<String, String> employerId(String value) => _is.ColumnValue(
    table.employerId,
    value,
  );

  _is.ColumnValue<String, String> fileName(String value) => _is.ColumnValue(
    table.fileName,
    value,
  );

  _is.ColumnValue<String, String> mimeType(String value) => _is.ColumnValue(
    table.mimeType,
    value,
  );

  _is.ColumnValue<int, int> sizeBytes(int value) => _is.ColumnValue(
    table.sizeBytes,
    value,
  );

  _is.ColumnValue<_idt.ByteData, _idt.ByteData> bytes(_idt.ByteData value) =>
      _is.ColumnValue(
        table.bytes,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ResumeFileTable extends _is.Table<int?> {
  ResumeFileTable({super.tableRelation}) : super(tableName: 'resume_file') {
    updateTable = ResumeFileUpdateTable(this);
    applicationId = _is.ColumnInt(
      'applicationId',
      this,
    );
    candidateId = _is.ColumnString(
      'candidateId',
      this,
    );
    employerId = _is.ColumnString(
      'employerId',
      this,
    );
    fileName = _is.ColumnString(
      'fileName',
      this,
    );
    mimeType = _is.ColumnString(
      'mimeType',
      this,
    );
    sizeBytes = _is.ColumnInt(
      'sizeBytes',
      this,
    );
    bytes = _is.ColumnByteData(
      'bytes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ResumeFileUpdateTable updateTable;

  late final _is.ColumnInt applicationId;

  late final _is.ColumnString candidateId;

  late final _is.ColumnString employerId;

  late final _is.ColumnString fileName;

  late final _is.ColumnString mimeType;

  late final _is.ColumnInt sizeBytes;

  late final _is.ColumnByteData bytes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    applicationId,
    candidateId,
    employerId,
    fileName,
    mimeType,
    sizeBytes,
    bytes,
    createdAt,
  ];
}

class ResumeFileInclude extends _is.IncludeObject {
  ResumeFileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ResumeFile.t;
}

class ResumeFileIncludeList extends _is.IncludeList {
  ResumeFileIncludeList._({
    _is.WhereExpressionBuilder<ResumeFileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ResumeFile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ResumeFile.t;
}

class ResumeFileRepository {
  const ResumeFileRepository._();

  /// Returns a list of [ResumeFile]s matching the given query parameters.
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
  Future<List<ResumeFile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeFileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeFileTable>? orderBy,
    _is.OrderByListBuilder<ResumeFileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ResumeFile>(
      where: where?.call(ResumeFile.t),
      orderBy: orderBy?.call(ResumeFile.t),
      orderByList: orderByList?.call(ResumeFile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ResumeFile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ResumeFile.t`.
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
  _ida.Stream<List<ResumeFile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeFileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeFileTable>? orderBy,
    _is.OrderByListBuilder<ResumeFileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ResumeFile>(
      where: where?.call(ResumeFile.t),
      orderBy: orderBy?.call(ResumeFile.t),
      orderByList: orderByList?.call(ResumeFile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ResumeFile] matching the given query parameters.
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
  Future<ResumeFile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeFileTable>? where,
    int? offset,
    _is.OrderByBuilder<ResumeFileTable>? orderBy,
    _is.OrderByListBuilder<ResumeFileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ResumeFile>(
      where: where?.call(ResumeFile.t),
      orderBy: orderBy?.call(ResumeFile.t),
      orderByList: orderByList?.call(ResumeFile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ResumeFile] by its [id] or null if no such row exists.
  Future<ResumeFile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ResumeFile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ResumeFile]s in the list and returns the inserted rows.
  ///
  /// The returned [ResumeFile]s will have their `id` fields set.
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
  Future<List<ResumeFile>> insert(
    _is.DatabaseSession session,
    List<ResumeFile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ResumeFile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ResumeFile] and returns the inserted row.
  ///
  /// The returned [ResumeFile] will have its `id` field set.
  Future<ResumeFile> insertRow(
    _is.DatabaseSession session,
    ResumeFile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ResumeFile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ResumeFile]s in the list and returns the resulting rows.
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
  /// The returned [ResumeFile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResumeFile>> upsert(
    _is.DatabaseSession session,
    List<ResumeFile> rows, {
    required _is.ColumnSelections<ResumeFileTable> conflictColumns,
    _is.ColumnSelections<ResumeFileTable>? updateColumns,
    _is.WhereExpressionBuilder<ResumeFileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ResumeFile>(
      rows,
      conflictColumns: conflictColumns(ResumeFile.t),
      updateColumns: updateColumns?.call(ResumeFile.t),
      updateWhere: updateWhere?.call(ResumeFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ResumeFile] and returns the resulting row.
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
  /// The returned [ResumeFile] will have its `id` field set.
  Future<ResumeFile?> upsertRow(
    _is.DatabaseSession session,
    ResumeFile row, {
    required _is.ColumnSelections<ResumeFileTable> conflictColumns,
    _is.ColumnSelections<ResumeFileTable>? updateColumns,
    _is.WhereExpressionBuilder<ResumeFileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ResumeFile>(
      row,
      conflictColumns: conflictColumns(ResumeFile.t),
      updateColumns: updateColumns?.call(ResumeFile.t),
      updateWhere: updateWhere?.call(ResumeFile.t),
      transaction: transaction,
    );
  }

  /// Updates all [ResumeFile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResumeFile>> update(
    _is.DatabaseSession session,
    List<ResumeFile> rows, {
    _is.ColumnSelections<ResumeFileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ResumeFile>(
      rows,
      columns: columns?.call(ResumeFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ResumeFile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ResumeFile> updateRow(
    _is.DatabaseSession session,
    ResumeFile row, {
    _is.ColumnSelections<ResumeFileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ResumeFile>(
      row,
      columns: columns?.call(ResumeFile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ResumeFile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ResumeFile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ResumeFileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ResumeFile>(
      id,
      columnValues: columnValues(ResumeFile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ResumeFile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResumeFile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ResumeFileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ResumeFileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResumeFileTable>? orderBy,
    _is.OrderByListBuilder<ResumeFileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ResumeFile>(
      columnValues: columnValues(ResumeFile.t.updateTable),
      where: where(ResumeFile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResumeFile.t),
      orderByList: orderByList?.call(ResumeFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ResumeFile]s in the list and returns the deleted rows.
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
  Future<List<ResumeFile>> delete(
    _is.DatabaseSession session,
    List<ResumeFile> rows, {
    _is.OrderByBuilder<ResumeFileTable>? orderBy,
    _is.OrderByListBuilder<ResumeFileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ResumeFile>(
      rows,
      orderBy: orderBy?.call(ResumeFile.t),
      orderByList: orderByList?.call(ResumeFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ResumeFile].
  Future<ResumeFile> deleteRow(
    _is.DatabaseSession session,
    ResumeFile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ResumeFile>(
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
  Future<List<ResumeFile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResumeFileTable> where,
    _is.OrderByBuilder<ResumeFileTable>? orderBy,
    _is.OrderByListBuilder<ResumeFileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ResumeFile>(
      where: where(ResumeFile.t),
      orderBy: orderBy?.call(ResumeFile.t),
      orderByList: orderByList?.call(ResumeFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResumeFileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ResumeFile>(
      where: where?.call(ResumeFile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ResumeFile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResumeFileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ResumeFile>(
      where: where(ResumeFile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
