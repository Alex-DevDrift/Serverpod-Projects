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

abstract class ApiProviderConfig
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ApiProviderConfig._({
    this.id,
    required this.ownerId,
    required this.providerName,
    required this.mode,
    required this.baseUrl,
    required this.modelName,
    required this.apiKey,
    required this.isActive,
    required this.updatedAt,
  });

  factory ApiProviderConfig({
    int? id,
    required _is.UuidValue ownerId,
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required String apiKey,
    required bool isActive,
    required DateTime updatedAt,
  }) = _ApiProviderConfigImpl;

  factory ApiProviderConfig.fromJson(Map<String, dynamic> jsonSerialization) {
    return ApiProviderConfig(
      id: jsonSerialization['id'] as int?,
      ownerId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      providerName: jsonSerialization['providerName'] as String,
      mode: jsonSerialization['mode'] as String,
      baseUrl: jsonSerialization['baseUrl'] as String,
      modelName: jsonSerialization['modelName'] as String,
      apiKey: jsonSerialization['apiKey'] as String,
      isActive: _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ApiProviderConfigTable();

  static const db = ApiProviderConfigRepository._();

  @override
  int? id;

  _is.UuidValue ownerId;

  String providerName;

  String mode;

  String baseUrl;

  String modelName;

  String apiKey;

  bool isActive;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ApiProviderConfig]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ApiProviderConfig copyWith({
    int? id,
    _is.UuidValue? ownerId,
    String? providerName,
    String? mode,
    String? baseUrl,
    String? modelName,
    String? apiKey,
    bool? isActive,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ApiProviderConfig',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'providerName': providerName,
      'mode': mode,
      'baseUrl': baseUrl,
      'modelName': modelName,
      'apiKey': apiKey,
      'isActive': isActive,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ApiProviderConfig',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'providerName': providerName,
      'mode': mode,
      'baseUrl': baseUrl,
      'modelName': modelName,
      'apiKey': apiKey,
      'isActive': isActive,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ApiProviderConfigInclude include() {
    return ApiProviderConfigInclude._();
  }

  static ApiProviderConfigIncludeList includeList({
    _is.WhereExpressionBuilder<ApiProviderConfigTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApiProviderConfigTable>? orderBy,
    _is.OrderByListBuilder<ApiProviderConfigTable>? orderByList,
    ApiProviderConfigInclude? include,
  }) {
    return ApiProviderConfigIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ApiProviderConfig.t),
      orderByList: orderByList?.call(ApiProviderConfig.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ApiProviderConfigImpl extends ApiProviderConfig {
  _ApiProviderConfigImpl({
    int? id,
    required _is.UuidValue ownerId,
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required String apiKey,
    required bool isActive,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         providerName: providerName,
         mode: mode,
         baseUrl: baseUrl,
         modelName: modelName,
         apiKey: apiKey,
         isActive: isActive,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ApiProviderConfig]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ApiProviderConfig copyWith({
    Object? id = _Undefined,
    _is.UuidValue? ownerId,
    String? providerName,
    String? mode,
    String? baseUrl,
    String? modelName,
    String? apiKey,
    bool? isActive,
    DateTime? updatedAt,
  }) {
    return ApiProviderConfig(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      providerName: providerName ?? this.providerName,
      mode: mode ?? this.mode,
      baseUrl: baseUrl ?? this.baseUrl,
      modelName: modelName ?? this.modelName,
      apiKey: apiKey ?? this.apiKey,
      isActive: isActive ?? this.isActive,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ApiProviderConfigUpdateTable
    extends _is.UpdateTable<ApiProviderConfigTable> {
  ApiProviderConfigUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.ownerId,
        value,
      );

  _is.ColumnValue<String, String> providerName(String value) => _is.ColumnValue(
    table.providerName,
    value,
  );

  _is.ColumnValue<String, String> mode(String value) => _is.ColumnValue(
    table.mode,
    value,
  );

  _is.ColumnValue<String, String> baseUrl(String value) => _is.ColumnValue(
    table.baseUrl,
    value,
  );

  _is.ColumnValue<String, String> modelName(String value) => _is.ColumnValue(
    table.modelName,
    value,
  );

  _is.ColumnValue<String, String> apiKey(String value) => _is.ColumnValue(
    table.apiKey,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ApiProviderConfigTable extends _is.Table<int?> {
  ApiProviderConfigTable({super.tableRelation})
    : super(tableName: 'api_provider_config') {
    updateTable = ApiProviderConfigUpdateTable(this);
    ownerId = _is.ColumnUuid(
      'ownerId',
      this,
    );
    providerName = _is.ColumnString(
      'providerName',
      this,
    );
    mode = _is.ColumnString(
      'mode',
      this,
    );
    baseUrl = _is.ColumnString(
      'baseUrl',
      this,
    );
    modelName = _is.ColumnString(
      'modelName',
      this,
    );
    apiKey = _is.ColumnString(
      'apiKey',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final ApiProviderConfigUpdateTable updateTable;

  late final _is.ColumnUuid ownerId;

  late final _is.ColumnString providerName;

  late final _is.ColumnString mode;

  late final _is.ColumnString baseUrl;

  late final _is.ColumnString modelName;

  late final _is.ColumnString apiKey;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    providerName,
    mode,
    baseUrl,
    modelName,
    apiKey,
    isActive,
    updatedAt,
  ];
}

class ApiProviderConfigInclude extends _is.IncludeObject {
  ApiProviderConfigInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ApiProviderConfig.t;
}

class ApiProviderConfigIncludeList extends _is.IncludeList {
  ApiProviderConfigIncludeList._({
    _is.WhereExpressionBuilder<ApiProviderConfigTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ApiProviderConfig.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ApiProviderConfig.t;
}

class ApiProviderConfigRepository {
  const ApiProviderConfigRepository._();

  /// Returns a list of [ApiProviderConfig]s matching the given query parameters.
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
  Future<List<ApiProviderConfig>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApiProviderConfigTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApiProviderConfigTable>? orderBy,
    _is.OrderByListBuilder<ApiProviderConfigTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ApiProviderConfig>(
      where: where?.call(ApiProviderConfig.t),
      orderBy: orderBy?.call(ApiProviderConfig.t),
      orderByList: orderByList?.call(ApiProviderConfig.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ApiProviderConfig]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ApiProviderConfig.t`.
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
  _ida.Stream<List<ApiProviderConfig>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApiProviderConfigTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApiProviderConfigTable>? orderBy,
    _is.OrderByListBuilder<ApiProviderConfigTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ApiProviderConfig>(
      where: where?.call(ApiProviderConfig.t),
      orderBy: orderBy?.call(ApiProviderConfig.t),
      orderByList: orderByList?.call(ApiProviderConfig.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ApiProviderConfig] matching the given query parameters.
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
  Future<ApiProviderConfig?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApiProviderConfigTable>? where,
    int? offset,
    _is.OrderByBuilder<ApiProviderConfigTable>? orderBy,
    _is.OrderByListBuilder<ApiProviderConfigTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ApiProviderConfig>(
      where: where?.call(ApiProviderConfig.t),
      orderBy: orderBy?.call(ApiProviderConfig.t),
      orderByList: orderByList?.call(ApiProviderConfig.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ApiProviderConfig] by its [id] or null if no such row exists.
  Future<ApiProviderConfig?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ApiProviderConfig>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ApiProviderConfig]s in the list and returns the inserted rows.
  ///
  /// The returned [ApiProviderConfig]s will have their `id` fields set.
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
  Future<List<ApiProviderConfig>> insert(
    _is.DatabaseSession session,
    List<ApiProviderConfig> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ApiProviderConfig>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ApiProviderConfig] and returns the inserted row.
  ///
  /// The returned [ApiProviderConfig] will have its `id` field set.
  Future<ApiProviderConfig> insertRow(
    _is.DatabaseSession session,
    ApiProviderConfig row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ApiProviderConfig>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ApiProviderConfig]s in the list and returns the resulting rows.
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
  /// The returned [ApiProviderConfig]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ApiProviderConfig>> upsert(
    _is.DatabaseSession session,
    List<ApiProviderConfig> rows, {
    required _is.ColumnSelections<ApiProviderConfigTable> conflictColumns,
    _is.ColumnSelections<ApiProviderConfigTable>? updateColumns,
    _is.WhereExpressionBuilder<ApiProviderConfigTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ApiProviderConfig>(
      rows,
      conflictColumns: conflictColumns(ApiProviderConfig.t),
      updateColumns: updateColumns?.call(ApiProviderConfig.t),
      updateWhere: updateWhere?.call(ApiProviderConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ApiProviderConfig] and returns the resulting row.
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
  /// The returned [ApiProviderConfig] will have its `id` field set.
  Future<ApiProviderConfig?> upsertRow(
    _is.DatabaseSession session,
    ApiProviderConfig row, {
    required _is.ColumnSelections<ApiProviderConfigTable> conflictColumns,
    _is.ColumnSelections<ApiProviderConfigTable>? updateColumns,
    _is.WhereExpressionBuilder<ApiProviderConfigTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ApiProviderConfig>(
      row,
      conflictColumns: conflictColumns(ApiProviderConfig.t),
      updateColumns: updateColumns?.call(ApiProviderConfig.t),
      updateWhere: updateWhere?.call(ApiProviderConfig.t),
      transaction: transaction,
    );
  }

  /// Updates all [ApiProviderConfig]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ApiProviderConfig>> update(
    _is.DatabaseSession session,
    List<ApiProviderConfig> rows, {
    _is.ColumnSelections<ApiProviderConfigTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ApiProviderConfig>(
      rows,
      columns: columns?.call(ApiProviderConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ApiProviderConfig]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ApiProviderConfig> updateRow(
    _is.DatabaseSession session,
    ApiProviderConfig row, {
    _is.ColumnSelections<ApiProviderConfigTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ApiProviderConfig>(
      row,
      columns: columns?.call(ApiProviderConfig.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ApiProviderConfig] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ApiProviderConfig?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ApiProviderConfigUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ApiProviderConfig>(
      id,
      columnValues: columnValues(ApiProviderConfig.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ApiProviderConfig]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ApiProviderConfig>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ApiProviderConfigUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ApiProviderConfigTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApiProviderConfigTable>? orderBy,
    _is.OrderByListBuilder<ApiProviderConfigTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ApiProviderConfig>(
      columnValues: columnValues(ApiProviderConfig.t.updateTable),
      where: where(ApiProviderConfig.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ApiProviderConfig.t),
      orderByList: orderByList?.call(ApiProviderConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ApiProviderConfig]s in the list and returns the deleted rows.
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
  Future<List<ApiProviderConfig>> delete(
    _is.DatabaseSession session,
    List<ApiProviderConfig> rows, {
    _is.OrderByBuilder<ApiProviderConfigTable>? orderBy,
    _is.OrderByListBuilder<ApiProviderConfigTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ApiProviderConfig>(
      rows,
      orderBy: orderBy?.call(ApiProviderConfig.t),
      orderByList: orderByList?.call(ApiProviderConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ApiProviderConfig].
  Future<ApiProviderConfig> deleteRow(
    _is.DatabaseSession session,
    ApiProviderConfig row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ApiProviderConfig>(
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
  Future<List<ApiProviderConfig>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ApiProviderConfigTable> where,
    _is.OrderByBuilder<ApiProviderConfigTable>? orderBy,
    _is.OrderByListBuilder<ApiProviderConfigTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ApiProviderConfig>(
      where: where(ApiProviderConfig.t),
      orderBy: orderBy?.call(ApiProviderConfig.t),
      orderByList: orderByList?.call(ApiProviderConfig.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApiProviderConfigTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ApiProviderConfig>(
      where: where?.call(ApiProviderConfig.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ApiProviderConfig] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ApiProviderConfigTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ApiProviderConfig>(
      where: where(ApiProviderConfig.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
