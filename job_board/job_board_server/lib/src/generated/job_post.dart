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

abstract class JobPost
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  JobPost._({
    this.id,
    required this.employerId,
    required this.title,
    required this.company,
    required this.jobType,
    required this.location,
    required this.description,
    required this.deadline,
    required this.status,
    required this.createdAt,
  });

  factory JobPost({
    int? id,
    required String employerId,
    required String title,
    required String company,
    required String jobType,
    required String location,
    required String description,
    required DateTime deadline,
    required String status,
    required DateTime createdAt,
  }) = _JobPostImpl;

  factory JobPost.fromJson(Map<String, dynamic> jsonSerialization) {
    return JobPost(
      id: jsonSerialization['id'] as int?,
      employerId: jsonSerialization['employerId'] as String,
      title: jsonSerialization['title'] as String,
      company: jsonSerialization['company'] as String,
      jobType: jsonSerialization['jobType'] as String,
      location: jsonSerialization['location'] as String,
      description: jsonSerialization['description'] as String,
      deadline: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['deadline'],
      ),
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = JobPostTable();

  static const db = JobPostRepository._();

  @override
  int? id;

  String employerId;

  String title;

  String company;

  String jobType;

  String location;

  String description;

  DateTime deadline;

  String status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [JobPost]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  JobPost copyWith({
    int? id,
    String? employerId,
    String? title,
    String? company,
    String? jobType,
    String? location,
    String? description,
    DateTime? deadline,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JobPost',
      if (id != null) 'id': id,
      'employerId': employerId,
      'title': title,
      'company': company,
      'jobType': jobType,
      'location': location,
      'description': description,
      'deadline': deadline.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JobPost',
      if (id != null) 'id': id,
      'employerId': employerId,
      'title': title,
      'company': company,
      'jobType': jobType,
      'location': location,
      'description': description,
      'deadline': deadline.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  static JobPostInclude include() {
    return JobPostInclude._();
  }

  static JobPostIncludeList includeList({
    _is.WhereExpressionBuilder<JobPostTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobPostTable>? orderBy,
    _is.OrderByListBuilder<JobPostTable>? orderByList,
    JobPostInclude? include,
  }) {
    return JobPostIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JobPost.t),
      orderByList: orderByList?.call(JobPost.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JobPostImpl extends JobPost {
  _JobPostImpl({
    int? id,
    required String employerId,
    required String title,
    required String company,
    required String jobType,
    required String location,
    required String description,
    required DateTime deadline,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         employerId: employerId,
         title: title,
         company: company,
         jobType: jobType,
         location: location,
         description: description,
         deadline: deadline,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [JobPost]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  JobPost copyWith({
    Object? id = _Undefined,
    String? employerId,
    String? title,
    String? company,
    String? jobType,
    String? location,
    String? description,
    DateTime? deadline,
    String? status,
    DateTime? createdAt,
  }) {
    return JobPost(
      id: id is int? ? id : this.id,
      employerId: employerId ?? this.employerId,
      title: title ?? this.title,
      company: company ?? this.company,
      jobType: jobType ?? this.jobType,
      location: location ?? this.location,
      description: description ?? this.description,
      deadline: deadline ?? this.deadline,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class JobPostUpdateTable extends _is.UpdateTable<JobPostTable> {
  JobPostUpdateTable(super.table);

  _is.ColumnValue<String, String> employerId(String value) => _is.ColumnValue(
    table.employerId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> company(String value) => _is.ColumnValue(
    table.company,
    value,
  );

  _is.ColumnValue<String, String> jobType(String value) => _is.ColumnValue(
    table.jobType,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> deadline(DateTime value) =>
      _is.ColumnValue(
        table.deadline,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class JobPostTable extends _is.Table<int?> {
  JobPostTable({super.tableRelation}) : super(tableName: 'job_post') {
    updateTable = JobPostUpdateTable(this);
    employerId = _is.ColumnString(
      'employerId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    company = _is.ColumnString(
      'company',
      this,
    );
    jobType = _is.ColumnString(
      'jobType',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    deadline = _is.ColumnDateTime(
      'deadline',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final JobPostUpdateTable updateTable;

  late final _is.ColumnString employerId;

  late final _is.ColumnString title;

  late final _is.ColumnString company;

  late final _is.ColumnString jobType;

  late final _is.ColumnString location;

  late final _is.ColumnString description;

  late final _is.ColumnDateTime deadline;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    employerId,
    title,
    company,
    jobType,
    location,
    description,
    deadline,
    status,
    createdAt,
  ];
}

class JobPostInclude extends _is.IncludeObject {
  JobPostInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => JobPost.t;
}

class JobPostIncludeList extends _is.IncludeList {
  JobPostIncludeList._({
    _is.WhereExpressionBuilder<JobPostTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(JobPost.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => JobPost.t;
}

class JobPostRepository {
  const JobPostRepository._();

  /// Returns a list of [JobPost]s matching the given query parameters.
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
  Future<List<JobPost>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobPostTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobPostTable>? orderBy,
    _is.OrderByListBuilder<JobPostTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<JobPost>(
      where: where?.call(JobPost.t),
      orderBy: orderBy?.call(JobPost.t),
      orderByList: orderByList?.call(JobPost.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [JobPost]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `JobPost.t`.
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
  _ida.Stream<List<JobPost>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobPostTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobPostTable>? orderBy,
    _is.OrderByListBuilder<JobPostTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<JobPost>(
      where: where?.call(JobPost.t),
      orderBy: orderBy?.call(JobPost.t),
      orderByList: orderByList?.call(JobPost.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [JobPost] matching the given query parameters.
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
  Future<JobPost?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobPostTable>? where,
    int? offset,
    _is.OrderByBuilder<JobPostTable>? orderBy,
    _is.OrderByListBuilder<JobPostTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<JobPost>(
      where: where?.call(JobPost.t),
      orderBy: orderBy?.call(JobPost.t),
      orderByList: orderByList?.call(JobPost.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [JobPost] by its [id] or null if no such row exists.
  Future<JobPost?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<JobPost>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [JobPost]s in the list and returns the inserted rows.
  ///
  /// The returned [JobPost]s will have their `id` fields set.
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
  Future<List<JobPost>> insert(
    _is.DatabaseSession session,
    List<JobPost> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<JobPost>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [JobPost] and returns the inserted row.
  ///
  /// The returned [JobPost] will have its `id` field set.
  Future<JobPost> insertRow(
    _is.DatabaseSession session,
    JobPost row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<JobPost>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [JobPost]s in the list and returns the resulting rows.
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
  /// The returned [JobPost]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JobPost>> upsert(
    _is.DatabaseSession session,
    List<JobPost> rows, {
    required _is.ColumnSelections<JobPostTable> conflictColumns,
    _is.ColumnSelections<JobPostTable>? updateColumns,
    _is.WhereExpressionBuilder<JobPostTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<JobPost>(
      rows,
      conflictColumns: conflictColumns(JobPost.t),
      updateColumns: updateColumns?.call(JobPost.t),
      updateWhere: updateWhere?.call(JobPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [JobPost] and returns the resulting row.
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
  /// The returned [JobPost] will have its `id` field set.
  Future<JobPost?> upsertRow(
    _is.DatabaseSession session,
    JobPost row, {
    required _is.ColumnSelections<JobPostTable> conflictColumns,
    _is.ColumnSelections<JobPostTable>? updateColumns,
    _is.WhereExpressionBuilder<JobPostTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<JobPost>(
      row,
      conflictColumns: conflictColumns(JobPost.t),
      updateColumns: updateColumns?.call(JobPost.t),
      updateWhere: updateWhere?.call(JobPost.t),
      transaction: transaction,
    );
  }

  /// Updates all [JobPost]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JobPost>> update(
    _is.DatabaseSession session,
    List<JobPost> rows, {
    _is.ColumnSelections<JobPostTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<JobPost>(
      rows,
      columns: columns?.call(JobPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [JobPost]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<JobPost> updateRow(
    _is.DatabaseSession session,
    JobPost row, {
    _is.ColumnSelections<JobPostTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<JobPost>(
      row,
      columns: columns?.call(JobPost.t),
      transaction: transaction,
    );
  }

  /// Updates a single [JobPost] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<JobPost?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<JobPostUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<JobPost>(
      id,
      columnValues: columnValues(JobPost.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [JobPost]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JobPost>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<JobPostUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<JobPostTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobPostTable>? orderBy,
    _is.OrderByListBuilder<JobPostTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<JobPost>(
      columnValues: columnValues(JobPost.t.updateTable),
      where: where(JobPost.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JobPost.t),
      orderByList: orderByList?.call(JobPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [JobPost]s in the list and returns the deleted rows.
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
  Future<List<JobPost>> delete(
    _is.DatabaseSession session,
    List<JobPost> rows, {
    _is.OrderByBuilder<JobPostTable>? orderBy,
    _is.OrderByListBuilder<JobPostTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<JobPost>(
      rows,
      orderBy: orderBy?.call(JobPost.t),
      orderByList: orderByList?.call(JobPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [JobPost].
  Future<JobPost> deleteRow(
    _is.DatabaseSession session,
    JobPost row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<JobPost>(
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
  Future<List<JobPost>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JobPostTable> where,
    _is.OrderByBuilder<JobPostTable>? orderBy,
    _is.OrderByListBuilder<JobPostTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<JobPost>(
      where: where(JobPost.t),
      orderBy: orderBy?.call(JobPost.t),
      orderByList: orderByList?.call(JobPost.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobPostTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<JobPost>(
      where: where?.call(JobPost.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [JobPost] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JobPostTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<JobPost>(
      where: where(JobPost.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
