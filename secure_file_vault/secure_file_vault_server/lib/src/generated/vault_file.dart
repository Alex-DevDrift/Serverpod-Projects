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

abstract class VaultFile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VaultFile._({
    this.id,
    required this.ownerId,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.bytes,
    required this.createdAt,
  });

  factory VaultFile({
    int? id,
    required String ownerId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required DateTime createdAt,
  }) = _VaultFileImpl;

  factory VaultFile.fromJson(Map<String, dynamic> jsonSerialization) {
    return VaultFile(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as String,
      fileName: jsonSerialization['fileName'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      bytes: _is.ByteDataJsonExtension.fromJson(jsonSerialization['bytes']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = VaultFileTable();

  static const db = VaultFileRepository._();

  @override
  int? id;

  String ownerId;

  String fileName;

  String mimeType;

  int sizeBytes;

  _idt.ByteData bytes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VaultFile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VaultFile copyWith({
    int? id,
    String? ownerId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VaultFile',
      if (id != null) 'id': id,
      'ownerId': ownerId,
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
      '__className__': 'VaultFile',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'bytes': bytes.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static VaultFileInclude include() {
    return VaultFileInclude._();
  }

  static VaultFileIncludeList includeList({
    _is.WhereExpressionBuilder<VaultFileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VaultFileTable>? orderBy,
    _is.OrderByListBuilder<VaultFileTable>? orderByList,
    VaultFileInclude? include,
  }) {
    return VaultFileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VaultFile.t),
      orderByList: orderByList?.call(VaultFile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VaultFileImpl extends VaultFile {
  _VaultFileImpl({
    int? id,
    required String ownerId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required _idt.ByteData bytes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         fileName: fileName,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         bytes: bytes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [VaultFile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VaultFile copyWith({
    Object? id = _Undefined,
    String? ownerId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    _idt.ByteData? bytes,
    DateTime? createdAt,
  }) {
    return VaultFile(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      bytes: bytes ?? this.bytes.clone(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class VaultFileUpdateTable extends _is.UpdateTable<VaultFileTable> {
  VaultFileUpdateTable(super.table);

  _is.ColumnValue<String, String> ownerId(String value) => _is.ColumnValue(
    table.ownerId,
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

class VaultFileTable extends _is.Table<int?> {
  VaultFileTable({super.tableRelation}) : super(tableName: 'vault_file') {
    updateTable = VaultFileUpdateTable(this);
    ownerId = _is.ColumnString(
      'ownerId',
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

  late final VaultFileUpdateTable updateTable;

  late final _is.ColumnString ownerId;

  late final _is.ColumnString fileName;

  late final _is.ColumnString mimeType;

  late final _is.ColumnInt sizeBytes;

  late final _is.ColumnByteData bytes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    fileName,
    mimeType,
    sizeBytes,
    bytes,
    createdAt,
  ];
}

class VaultFileInclude extends _is.IncludeObject {
  VaultFileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VaultFile.t;
}

class VaultFileIncludeList extends _is.IncludeList {
  VaultFileIncludeList._({
    _is.WhereExpressionBuilder<VaultFileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VaultFile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VaultFile.t;
}

class VaultFileRepository {
  const VaultFileRepository._();

  /// Returns a list of [VaultFile]s matching the given query parameters.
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
  Future<List<VaultFile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VaultFileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VaultFileTable>? orderBy,
    _is.OrderByListBuilder<VaultFileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VaultFile>(
      where: where?.call(VaultFile.t),
      orderBy: orderBy?.call(VaultFile.t),
      orderByList: orderByList?.call(VaultFile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VaultFile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VaultFile.t`.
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
  _ida.Stream<List<VaultFile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VaultFileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VaultFileTable>? orderBy,
    _is.OrderByListBuilder<VaultFileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VaultFile>(
      where: where?.call(VaultFile.t),
      orderBy: orderBy?.call(VaultFile.t),
      orderByList: orderByList?.call(VaultFile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VaultFile] matching the given query parameters.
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
  Future<VaultFile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VaultFileTable>? where,
    int? offset,
    _is.OrderByBuilder<VaultFileTable>? orderBy,
    _is.OrderByListBuilder<VaultFileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VaultFile>(
      where: where?.call(VaultFile.t),
      orderBy: orderBy?.call(VaultFile.t),
      orderByList: orderByList?.call(VaultFile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VaultFile] by its [id] or null if no such row exists.
  Future<VaultFile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VaultFile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VaultFile]s in the list and returns the inserted rows.
  ///
  /// The returned [VaultFile]s will have their `id` fields set.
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
  Future<List<VaultFile>> insert(
    _is.DatabaseSession session,
    List<VaultFile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VaultFile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VaultFile] and returns the inserted row.
  ///
  /// The returned [VaultFile] will have its `id` field set.
  Future<VaultFile> insertRow(
    _is.DatabaseSession session,
    VaultFile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VaultFile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VaultFile]s in the list and returns the resulting rows.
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
  /// The returned [VaultFile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VaultFile>> upsert(
    _is.DatabaseSession session,
    List<VaultFile> rows, {
    required _is.ColumnSelections<VaultFileTable> conflictColumns,
    _is.ColumnSelections<VaultFileTable>? updateColumns,
    _is.WhereExpressionBuilder<VaultFileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VaultFile>(
      rows,
      conflictColumns: conflictColumns(VaultFile.t),
      updateColumns: updateColumns?.call(VaultFile.t),
      updateWhere: updateWhere?.call(VaultFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VaultFile] and returns the resulting row.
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
  /// The returned [VaultFile] will have its `id` field set.
  Future<VaultFile?> upsertRow(
    _is.DatabaseSession session,
    VaultFile row, {
    required _is.ColumnSelections<VaultFileTable> conflictColumns,
    _is.ColumnSelections<VaultFileTable>? updateColumns,
    _is.WhereExpressionBuilder<VaultFileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VaultFile>(
      row,
      conflictColumns: conflictColumns(VaultFile.t),
      updateColumns: updateColumns?.call(VaultFile.t),
      updateWhere: updateWhere?.call(VaultFile.t),
      transaction: transaction,
    );
  }

  /// Updates all [VaultFile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VaultFile>> update(
    _is.DatabaseSession session,
    List<VaultFile> rows, {
    _is.ColumnSelections<VaultFileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VaultFile>(
      rows,
      columns: columns?.call(VaultFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VaultFile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VaultFile> updateRow(
    _is.DatabaseSession session,
    VaultFile row, {
    _is.ColumnSelections<VaultFileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VaultFile>(
      row,
      columns: columns?.call(VaultFile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VaultFile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VaultFile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VaultFileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VaultFile>(
      id,
      columnValues: columnValues(VaultFile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VaultFile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VaultFile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VaultFileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VaultFileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VaultFileTable>? orderBy,
    _is.OrderByListBuilder<VaultFileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VaultFile>(
      columnValues: columnValues(VaultFile.t.updateTable),
      where: where(VaultFile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VaultFile.t),
      orderByList: orderByList?.call(VaultFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VaultFile]s in the list and returns the deleted rows.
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
  Future<List<VaultFile>> delete(
    _is.DatabaseSession session,
    List<VaultFile> rows, {
    _is.OrderByBuilder<VaultFileTable>? orderBy,
    _is.OrderByListBuilder<VaultFileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VaultFile>(
      rows,
      orderBy: orderBy?.call(VaultFile.t),
      orderByList: orderByList?.call(VaultFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VaultFile].
  Future<VaultFile> deleteRow(
    _is.DatabaseSession session,
    VaultFile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VaultFile>(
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
  Future<List<VaultFile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VaultFileTable> where,
    _is.OrderByBuilder<VaultFileTable>? orderBy,
    _is.OrderByListBuilder<VaultFileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VaultFile>(
      where: where(VaultFile.t),
      orderBy: orderBy?.call(VaultFile.t),
      orderByList: orderByList?.call(VaultFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VaultFileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VaultFile>(
      where: where?.call(VaultFile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VaultFile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VaultFileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VaultFile>(
      where: where(VaultFile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
