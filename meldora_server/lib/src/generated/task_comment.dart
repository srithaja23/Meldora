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

abstract class TaskComment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TaskComment._({
    this.id,
    required this.taskId,
    required this.authorUserId,
    required this.authorName,
    required this.content,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory TaskComment({
    int? id,
    required int taskId,
    required _is.UuidValue authorUserId,
    required String authorName,
    required String content,
    DateTime? createdAt,
  }) = _TaskCommentImpl;

  factory TaskComment.fromJson(Map<String, dynamic> jsonSerialization) {
    return TaskComment(
      id: jsonSerialization['id'] as int?,
      taskId: jsonSerialization['taskId'] as int,
      authorUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authorUserId'],
      ),
      authorName: jsonSerialization['authorName'] as String,
      content: jsonSerialization['content'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = TaskCommentTable();

  static const db = TaskCommentRepository._();

  @override
  int? id;

  int taskId;

  _is.UuidValue authorUserId;

  String authorName;

  String content;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TaskComment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TaskComment copyWith({
    int? id,
    int? taskId,
    _is.UuidValue? authorUserId,
    String? authorName,
    String? content,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TaskComment',
      if (id != null) 'id': id,
      'taskId': taskId,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'content': content,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TaskComment',
      if (id != null) 'id': id,
      'taskId': taskId,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'content': content,
      'createdAt': createdAt.toJson(),
    };
  }

  static TaskCommentInclude include() {
    return TaskCommentInclude._();
  }

  static TaskCommentIncludeList includeList({
    _is.WhereExpressionBuilder<TaskCommentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TaskCommentTable>? orderBy,
    _is.OrderByListBuilder<TaskCommentTable>? orderByList,
    TaskCommentInclude? include,
  }) {
    return TaskCommentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TaskComment.t),
      orderByList: orderByList?.call(TaskComment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TaskCommentImpl extends TaskComment {
  _TaskCommentImpl({
    int? id,
    required int taskId,
    required _is.UuidValue authorUserId,
    required String authorName,
    required String content,
    DateTime? createdAt,
  }) : super._(
         id: id,
         taskId: taskId,
         authorUserId: authorUserId,
         authorName: authorName,
         content: content,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TaskComment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TaskComment copyWith({
    Object? id = _Undefined,
    int? taskId,
    _is.UuidValue? authorUserId,
    String? authorName,
    String? content,
    DateTime? createdAt,
  }) {
    return TaskComment(
      id: id is int? ? id : this.id,
      taskId: taskId ?? this.taskId,
      authorUserId: authorUserId ?? this.authorUserId,
      authorName: authorName ?? this.authorName,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TaskCommentUpdateTable extends _is.UpdateTable<TaskCommentTable> {
  TaskCommentUpdateTable(super.table);

  _is.ColumnValue<int, int> taskId(int value) => _is.ColumnValue(
    table.taskId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authorUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authorUserId,
    value,
  );

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<String, String> content(String value) => _is.ColumnValue(
    table.content,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class TaskCommentTable extends _is.Table<int?> {
  TaskCommentTable({super.tableRelation}) : super(tableName: 'task_comment') {
    updateTable = TaskCommentUpdateTable(this);
    taskId = _is.ColumnInt(
      'taskId',
      this,
    );
    authorUserId = _is.ColumnUuid(
      'authorUserId',
      this,
    );
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    content = _is.ColumnString(
      'content',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final TaskCommentUpdateTable updateTable;

  late final _is.ColumnInt taskId;

  late final _is.ColumnUuid authorUserId;

  late final _is.ColumnString authorName;

  late final _is.ColumnString content;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    taskId,
    authorUserId,
    authorName,
    content,
    createdAt,
  ];
}

class TaskCommentInclude extends _is.IncludeObject {
  TaskCommentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TaskComment.t;
}

class TaskCommentIncludeList extends _is.IncludeList {
  TaskCommentIncludeList._({
    _is.WhereExpressionBuilder<TaskCommentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TaskComment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TaskComment.t;
}

class TaskCommentRepository {
  const TaskCommentRepository._();

  /// Returns a list of [TaskComment]s matching the given query parameters.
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
  Future<List<TaskComment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TaskCommentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TaskCommentTable>? orderBy,
    _is.OrderByListBuilder<TaskCommentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TaskComment>(
      where: where?.call(TaskComment.t),
      orderBy: orderBy?.call(TaskComment.t),
      orderByList: orderByList?.call(TaskComment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TaskComment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TaskComment.t`.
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
  _ida.Stream<List<TaskComment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TaskCommentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TaskCommentTable>? orderBy,
    _is.OrderByListBuilder<TaskCommentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TaskComment>(
      where: where?.call(TaskComment.t),
      orderBy: orderBy?.call(TaskComment.t),
      orderByList: orderByList?.call(TaskComment.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TaskComment] matching the given query parameters.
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
  Future<TaskComment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TaskCommentTable>? where,
    int? offset,
    _is.OrderByBuilder<TaskCommentTable>? orderBy,
    _is.OrderByListBuilder<TaskCommentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TaskComment>(
      where: where?.call(TaskComment.t),
      orderBy: orderBy?.call(TaskComment.t),
      orderByList: orderByList?.call(TaskComment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TaskComment] by its [id] or null if no such row exists.
  Future<TaskComment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TaskComment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TaskComment]s in the list and returns the inserted rows.
  ///
  /// The returned [TaskComment]s will have their `id` fields set.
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
  Future<List<TaskComment>> insert(
    _is.DatabaseSession session,
    List<TaskComment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TaskComment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TaskComment] and returns the inserted row.
  ///
  /// The returned [TaskComment] will have its `id` field set.
  Future<TaskComment> insertRow(
    _is.DatabaseSession session,
    TaskComment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TaskComment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TaskComment]s in the list and returns the resulting rows.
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
  /// The returned [TaskComment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TaskComment>> upsert(
    _is.DatabaseSession session,
    List<TaskComment> rows, {
    required _is.ColumnSelections<TaskCommentTable> conflictColumns,
    _is.ColumnSelections<TaskCommentTable>? updateColumns,
    _is.WhereExpressionBuilder<TaskCommentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TaskComment>(
      rows,
      conflictColumns: conflictColumns(TaskComment.t),
      updateColumns: updateColumns?.call(TaskComment.t),
      updateWhere: updateWhere?.call(TaskComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TaskComment] and returns the resulting row.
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
  /// The returned [TaskComment] will have its `id` field set.
  Future<TaskComment?> upsertRow(
    _is.DatabaseSession session,
    TaskComment row, {
    required _is.ColumnSelections<TaskCommentTable> conflictColumns,
    _is.ColumnSelections<TaskCommentTable>? updateColumns,
    _is.WhereExpressionBuilder<TaskCommentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TaskComment>(
      row,
      conflictColumns: conflictColumns(TaskComment.t),
      updateColumns: updateColumns?.call(TaskComment.t),
      updateWhere: updateWhere?.call(TaskComment.t),
      transaction: transaction,
    );
  }

  /// Updates all [TaskComment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TaskComment>> update(
    _is.DatabaseSession session,
    List<TaskComment> rows, {
    _is.ColumnSelections<TaskCommentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TaskComment>(
      rows,
      columns: columns?.call(TaskComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TaskComment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TaskComment> updateRow(
    _is.DatabaseSession session,
    TaskComment row, {
    _is.ColumnSelections<TaskCommentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TaskComment>(
      row,
      columns: columns?.call(TaskComment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TaskComment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TaskComment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TaskCommentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TaskComment>(
      id,
      columnValues: columnValues(TaskComment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TaskComment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TaskComment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TaskCommentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TaskCommentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TaskCommentTable>? orderBy,
    _is.OrderByListBuilder<TaskCommentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TaskComment>(
      columnValues: columnValues(TaskComment.t.updateTable),
      where: where(TaskComment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TaskComment.t),
      orderByList: orderByList?.call(TaskComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TaskComment]s in the list and returns the deleted rows.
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
  Future<List<TaskComment>> delete(
    _is.DatabaseSession session,
    List<TaskComment> rows, {
    _is.OrderByBuilder<TaskCommentTable>? orderBy,
    _is.OrderByListBuilder<TaskCommentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TaskComment>(
      rows,
      orderBy: orderBy?.call(TaskComment.t),
      orderByList: orderByList?.call(TaskComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TaskComment].
  Future<TaskComment> deleteRow(
    _is.DatabaseSession session,
    TaskComment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TaskComment>(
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
  Future<List<TaskComment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TaskCommentTable> where,
    _is.OrderByBuilder<TaskCommentTable>? orderBy,
    _is.OrderByListBuilder<TaskCommentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TaskComment>(
      where: where(TaskComment.t),
      orderBy: orderBy?.call(TaskComment.t),
      orderByList: orderByList?.call(TaskComment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TaskCommentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TaskComment>(
      where: where?.call(TaskComment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TaskComment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TaskCommentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TaskComment>(
      where: where(TaskComment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
