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

abstract class IdeaSupport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  IdeaSupport._({
    this.id,
    required this.ideaId,
    required this.userId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory IdeaSupport({
    int? id,
    required int ideaId,
    required _is.UuidValue userId,
    DateTime? createdAt,
  }) = _IdeaSupportImpl;

  factory IdeaSupport.fromJson(Map<String, dynamic> jsonSerialization) {
    return IdeaSupport(
      id: jsonSerialization['id'] as int?,
      ideaId: jsonSerialization['ideaId'] as int,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = IdeaSupportTable();

  static const db = IdeaSupportRepository._();

  @override
  int? id;

  int ideaId;

  _is.UuidValue userId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [IdeaSupport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  IdeaSupport copyWith({
    int? id,
    int? ideaId,
    _is.UuidValue? userId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IdeaSupport',
      if (id != null) 'id': id,
      'ideaId': ideaId,
      'userId': userId.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IdeaSupport',
      if (id != null) 'id': id,
      'ideaId': ideaId,
      'userId': userId.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static IdeaSupportInclude include() {
    return IdeaSupportInclude._();
  }

  static IdeaSupportIncludeList includeList({
    _is.WhereExpressionBuilder<IdeaSupportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IdeaSupportTable>? orderBy,
    _is.OrderByListBuilder<IdeaSupportTable>? orderByList,
    IdeaSupportInclude? include,
  }) {
    return IdeaSupportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IdeaSupport.t),
      orderByList: orderByList?.call(IdeaSupport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IdeaSupportImpl extends IdeaSupport {
  _IdeaSupportImpl({
    int? id,
    required int ideaId,
    required _is.UuidValue userId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ideaId: ideaId,
         userId: userId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [IdeaSupport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  IdeaSupport copyWith({
    Object? id = _Undefined,
    int? ideaId,
    _is.UuidValue? userId,
    DateTime? createdAt,
  }) {
    return IdeaSupport(
      id: id is int? ? id : this.id,
      ideaId: ideaId ?? this.ideaId,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class IdeaSupportUpdateTable extends _is.UpdateTable<IdeaSupportTable> {
  IdeaSupportUpdateTable(super.table);

  _is.ColumnValue<int, int> ideaId(int value) => _is.ColumnValue(
    table.ideaId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class IdeaSupportTable extends _is.Table<int?> {
  IdeaSupportTable({super.tableRelation}) : super(tableName: 'idea_support') {
    updateTable = IdeaSupportUpdateTable(this);
    ideaId = _is.ColumnInt(
      'ideaId',
      this,
    );
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final IdeaSupportUpdateTable updateTable;

  late final _is.ColumnInt ideaId;

  late final _is.ColumnUuid userId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ideaId,
    userId,
    createdAt,
  ];
}

class IdeaSupportInclude extends _is.IncludeObject {
  IdeaSupportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => IdeaSupport.t;
}

class IdeaSupportIncludeList extends _is.IncludeList {
  IdeaSupportIncludeList._({
    _is.WhereExpressionBuilder<IdeaSupportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(IdeaSupport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => IdeaSupport.t;
}

class IdeaSupportRepository {
  const IdeaSupportRepository._();

  /// Returns a list of [IdeaSupport]s matching the given query parameters.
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
  Future<List<IdeaSupport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IdeaSupportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IdeaSupportTable>? orderBy,
    _is.OrderByListBuilder<IdeaSupportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<IdeaSupport>(
      where: where?.call(IdeaSupport.t),
      orderBy: orderBy?.call(IdeaSupport.t),
      orderByList: orderByList?.call(IdeaSupport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [IdeaSupport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `IdeaSupport.t`.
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
  _ida.Stream<List<IdeaSupport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IdeaSupportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IdeaSupportTable>? orderBy,
    _is.OrderByListBuilder<IdeaSupportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<IdeaSupport>(
      where: where?.call(IdeaSupport.t),
      orderBy: orderBy?.call(IdeaSupport.t),
      orderByList: orderByList?.call(IdeaSupport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [IdeaSupport] matching the given query parameters.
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
  Future<IdeaSupport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IdeaSupportTable>? where,
    int? offset,
    _is.OrderByBuilder<IdeaSupportTable>? orderBy,
    _is.OrderByListBuilder<IdeaSupportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<IdeaSupport>(
      where: where?.call(IdeaSupport.t),
      orderBy: orderBy?.call(IdeaSupport.t),
      orderByList: orderByList?.call(IdeaSupport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [IdeaSupport] by its [id] or null if no such row exists.
  Future<IdeaSupport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<IdeaSupport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [IdeaSupport]s in the list and returns the inserted rows.
  ///
  /// The returned [IdeaSupport]s will have their `id` fields set.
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
  Future<List<IdeaSupport>> insert(
    _is.DatabaseSession session,
    List<IdeaSupport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<IdeaSupport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [IdeaSupport] and returns the inserted row.
  ///
  /// The returned [IdeaSupport] will have its `id` field set.
  Future<IdeaSupport> insertRow(
    _is.DatabaseSession session,
    IdeaSupport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<IdeaSupport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [IdeaSupport]s in the list and returns the resulting rows.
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
  /// The returned [IdeaSupport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IdeaSupport>> upsert(
    _is.DatabaseSession session,
    List<IdeaSupport> rows, {
    required _is.ColumnSelections<IdeaSupportTable> conflictColumns,
    _is.ColumnSelections<IdeaSupportTable>? updateColumns,
    _is.WhereExpressionBuilder<IdeaSupportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<IdeaSupport>(
      rows,
      conflictColumns: conflictColumns(IdeaSupport.t),
      updateColumns: updateColumns?.call(IdeaSupport.t),
      updateWhere: updateWhere?.call(IdeaSupport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [IdeaSupport] and returns the resulting row.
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
  /// The returned [IdeaSupport] will have its `id` field set.
  Future<IdeaSupport?> upsertRow(
    _is.DatabaseSession session,
    IdeaSupport row, {
    required _is.ColumnSelections<IdeaSupportTable> conflictColumns,
    _is.ColumnSelections<IdeaSupportTable>? updateColumns,
    _is.WhereExpressionBuilder<IdeaSupportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<IdeaSupport>(
      row,
      conflictColumns: conflictColumns(IdeaSupport.t),
      updateColumns: updateColumns?.call(IdeaSupport.t),
      updateWhere: updateWhere?.call(IdeaSupport.t),
      transaction: transaction,
    );
  }

  /// Updates all [IdeaSupport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IdeaSupport>> update(
    _is.DatabaseSession session,
    List<IdeaSupport> rows, {
    _is.ColumnSelections<IdeaSupportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<IdeaSupport>(
      rows,
      columns: columns?.call(IdeaSupport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [IdeaSupport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<IdeaSupport> updateRow(
    _is.DatabaseSession session,
    IdeaSupport row, {
    _is.ColumnSelections<IdeaSupportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<IdeaSupport>(
      row,
      columns: columns?.call(IdeaSupport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [IdeaSupport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<IdeaSupport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<IdeaSupportUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<IdeaSupport>(
      id,
      columnValues: columnValues(IdeaSupport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [IdeaSupport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IdeaSupport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<IdeaSupportUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<IdeaSupportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IdeaSupportTable>? orderBy,
    _is.OrderByListBuilder<IdeaSupportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<IdeaSupport>(
      columnValues: columnValues(IdeaSupport.t.updateTable),
      where: where(IdeaSupport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IdeaSupport.t),
      orderByList: orderByList?.call(IdeaSupport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [IdeaSupport]s in the list and returns the deleted rows.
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
  Future<List<IdeaSupport>> delete(
    _is.DatabaseSession session,
    List<IdeaSupport> rows, {
    _is.OrderByBuilder<IdeaSupportTable>? orderBy,
    _is.OrderByListBuilder<IdeaSupportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<IdeaSupport>(
      rows,
      orderBy: orderBy?.call(IdeaSupport.t),
      orderByList: orderByList?.call(IdeaSupport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [IdeaSupport].
  Future<IdeaSupport> deleteRow(
    _is.DatabaseSession session,
    IdeaSupport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<IdeaSupport>(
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
  Future<List<IdeaSupport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IdeaSupportTable> where,
    _is.OrderByBuilder<IdeaSupportTable>? orderBy,
    _is.OrderByListBuilder<IdeaSupportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<IdeaSupport>(
      where: where(IdeaSupport.t),
      orderBy: orderBy?.call(IdeaSupport.t),
      orderByList: orderByList?.call(IdeaSupport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IdeaSupportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<IdeaSupport>(
      where: where?.call(IdeaSupport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [IdeaSupport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IdeaSupportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<IdeaSupport>(
      where: where(IdeaSupport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
