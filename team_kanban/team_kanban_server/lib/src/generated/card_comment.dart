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

abstract class CardComment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CardComment._({
    this.id,
    required this.cardId,
    required this.authorId,
    required this.body,
    required this.createdAt,
  });

  factory CardComment({
    int? id,
    required int cardId,
    required String authorId,
    required String body,
    required DateTime createdAt,
  }) = _CardCommentImpl;

  factory CardComment.fromJson(Map<String, dynamic> jsonSerialization) {
    return CardComment(
      id: jsonSerialization['id'] as int?,
      cardId: jsonSerialization['cardId'] as int,
      authorId: jsonSerialization['authorId'] as String,
      body: jsonSerialization['body'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CardCommentTable();

  static const db = CardCommentRepository._();

  @override
  int? id;

  int cardId;

  String authorId;

  String body;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CardComment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CardComment copyWith({
    int? id,
    int? cardId,
    String? authorId,
    String? body,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CardComment',
      if (id != null) 'id': id,
      'cardId': cardId,
      'authorId': authorId,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CardComment',
      if (id != null) 'id': id,
      'cardId': cardId,
      'authorId': authorId,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  static CardCommentInclude include() {
    return CardCommentInclude._();
  }

  static CardCommentIncludeList includeList({
    _is.WhereExpressionBuilder<CardCommentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CardCommentTable>? orderBy,
    _is.OrderByListBuilder<CardCommentTable>? orderByList,
    CardCommentInclude? include,
  }) {
    return CardCommentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CardComment.t),
      orderByList: orderByList?.call(CardComment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CardCommentImpl extends CardComment {
  _CardCommentImpl({
    int? id,
    required int cardId,
    required String authorId,
    required String body,
    required DateTime createdAt,
  }) : super._(
         id: id,
         cardId: cardId,
         authorId: authorId,
         body: body,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CardComment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CardComment copyWith({
    Object? id = _Undefined,
    int? cardId,
    String? authorId,
    String? body,
    DateTime? createdAt,
  }) {
    return CardComment(
      id: id is int? ? id : this.id,
      cardId: cardId ?? this.cardId,
      authorId: authorId ?? this.authorId,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CardCommentUpdateTable extends _is.UpdateTable<CardCommentTable> {
  CardCommentUpdateTable(super.table);

  _is.ColumnValue<int, int> cardId(int value) => _is.ColumnValue(
    table.cardId,
    value,
  );

  _is.ColumnValue<String, String> authorId(String value) => _is.ColumnValue(
    table.authorId,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CardCommentTable extends _is.Table<int?> {
  CardCommentTable({super.tableRelation}) : super(tableName: 'card_comment') {
    updateTable = CardCommentUpdateTable(this);
    cardId = _is.ColumnInt(
      'cardId',
      this,
    );
    authorId = _is.ColumnString(
      'authorId',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CardCommentUpdateTable updateTable;

  late final _is.ColumnInt cardId;

  late final _is.ColumnString authorId;

  late final _is.ColumnString body;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    cardId,
    authorId,
    body,
    createdAt,
  ];
}

class CardCommentInclude extends _is.IncludeObject {
  CardCommentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CardComment.t;
}

class CardCommentIncludeList extends _is.IncludeList {
  CardCommentIncludeList._({
    _is.WhereExpressionBuilder<CardCommentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CardComment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CardComment.t;
}

class CardCommentRepository {
  const CardCommentRepository._();

  /// Returns a list of [CardComment]s matching the given query parameters.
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
  Future<List<CardComment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CardCommentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CardCommentTable>? orderBy,
    _is.OrderByListBuilder<CardCommentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CardComment>(
      where: where?.call(CardComment.t),
      orderBy: orderBy?.call(CardComment.t),
      orderByList: orderByList?.call(CardComment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CardComment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CardComment.t`.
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
  _ida.Stream<List<CardComment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CardCommentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CardCommentTable>? orderBy,
    _is.OrderByListBuilder<CardCommentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CardComment>(
      where: where?.call(CardComment.t),
      orderBy: orderBy?.call(CardComment.t),
      orderByList: orderByList?.call(CardComment.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CardComment] matching the given query parameters.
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
  Future<CardComment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CardCommentTable>? where,
    int? offset,
    _is.OrderByBuilder<CardCommentTable>? orderBy,
    _is.OrderByListBuilder<CardCommentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CardComment>(
      where: where?.call(CardComment.t),
      orderBy: orderBy?.call(CardComment.t),
      orderByList: orderByList?.call(CardComment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CardComment] by its [id] or null if no such row exists.
  Future<CardComment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CardComment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CardComment]s in the list and returns the inserted rows.
  ///
  /// The returned [CardComment]s will have their `id` fields set.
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
  Future<List<CardComment>> insert(
    _is.DatabaseSession session,
    List<CardComment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CardComment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CardComment] and returns the inserted row.
  ///
  /// The returned [CardComment] will have its `id` field set.
  Future<CardComment> insertRow(
    _is.DatabaseSession session,
    CardComment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CardComment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CardComment]s in the list and returns the resulting rows.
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
  /// The returned [CardComment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CardComment>> upsert(
    _is.DatabaseSession session,
    List<CardComment> rows, {
    required _is.ColumnSelections<CardCommentTable> conflictColumns,
    _is.ColumnSelections<CardCommentTable>? updateColumns,
    _is.WhereExpressionBuilder<CardCommentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CardComment>(
      rows,
      conflictColumns: conflictColumns(CardComment.t),
      updateColumns: updateColumns?.call(CardComment.t),
      updateWhere: updateWhere?.call(CardComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CardComment] and returns the resulting row.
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
  /// The returned [CardComment] will have its `id` field set.
  Future<CardComment?> upsertRow(
    _is.DatabaseSession session,
    CardComment row, {
    required _is.ColumnSelections<CardCommentTable> conflictColumns,
    _is.ColumnSelections<CardCommentTable>? updateColumns,
    _is.WhereExpressionBuilder<CardCommentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CardComment>(
      row,
      conflictColumns: conflictColumns(CardComment.t),
      updateColumns: updateColumns?.call(CardComment.t),
      updateWhere: updateWhere?.call(CardComment.t),
      transaction: transaction,
    );
  }

  /// Updates all [CardComment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CardComment>> update(
    _is.DatabaseSession session,
    List<CardComment> rows, {
    _is.ColumnSelections<CardCommentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CardComment>(
      rows,
      columns: columns?.call(CardComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CardComment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CardComment> updateRow(
    _is.DatabaseSession session,
    CardComment row, {
    _is.ColumnSelections<CardCommentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CardComment>(
      row,
      columns: columns?.call(CardComment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CardComment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CardComment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CardCommentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CardComment>(
      id,
      columnValues: columnValues(CardComment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CardComment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CardComment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CardCommentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CardCommentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CardCommentTable>? orderBy,
    _is.OrderByListBuilder<CardCommentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CardComment>(
      columnValues: columnValues(CardComment.t.updateTable),
      where: where(CardComment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CardComment.t),
      orderByList: orderByList?.call(CardComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CardComment]s in the list and returns the deleted rows.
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
  Future<List<CardComment>> delete(
    _is.DatabaseSession session,
    List<CardComment> rows, {
    _is.OrderByBuilder<CardCommentTable>? orderBy,
    _is.OrderByListBuilder<CardCommentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CardComment>(
      rows,
      orderBy: orderBy?.call(CardComment.t),
      orderByList: orderByList?.call(CardComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CardComment].
  Future<CardComment> deleteRow(
    _is.DatabaseSession session,
    CardComment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CardComment>(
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
  Future<List<CardComment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CardCommentTable> where,
    _is.OrderByBuilder<CardCommentTable>? orderBy,
    _is.OrderByListBuilder<CardCommentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CardComment>(
      where: where(CardComment.t),
      orderBy: orderBy?.call(CardComment.t),
      orderByList: orderByList?.call(CardComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CardCommentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CardComment>(
      where: where?.call(CardComment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CardComment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CardCommentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CardComment>(
      where: where(CardComment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
