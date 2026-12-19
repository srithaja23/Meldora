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
import 'challenge_status.dart' as _i79y6kyx;
import 'priority_level.dart' as _i5hi2tep;

abstract class Challenge
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Challenge._({
    this.id,
    required this.roomId,
    required this.title,
    required this.description,
    _i5hi2tep.PriorityLevel? priority,
    this.deadline,
    required this.createdByUserId,
    required this.createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : priority = priority ?? _i5hi2tep.PriorityLevel.medium,
       status = status ?? _i79y6kyx.ChallengeStatus.open,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Challenge({
    int? id,
    required int roomId,
    required String title,
    required String description,
    _i5hi2tep.PriorityLevel? priority,
    DateTime? deadline,
    required _is.UuidValue createdByUserId,
    required String createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ChallengeImpl;

  factory Challenge.fromJson(Map<String, dynamic> jsonSerialization) {
    return Challenge(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      priority: jsonSerialization['priority'] == null
          ? null
          : _i5hi2tep.PriorityLevel.fromJson(
              (jsonSerialization['priority'] as String),
            ),
      deadline: jsonSerialization['deadline'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['deadline']),
      createdByUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['createdByUserId'],
      ),
      createdByName: jsonSerialization['createdByName'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i79y6kyx.ChallengeStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ChallengeTable();

  static const db = ChallengeRepository._();

  @override
  int? id;

  int roomId;

  String title;

  String description;

  _i5hi2tep.PriorityLevel priority;

  DateTime? deadline;

  _is.UuidValue createdByUserId;

  String createdByName;

  _i79y6kyx.ChallengeStatus status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Challenge]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Challenge copyWith({
    int? id,
    int? roomId,
    String? title,
    String? description,
    _i5hi2tep.PriorityLevel? priority,
    DateTime? deadline = const _is.$UndefinedDateTime(),
    _is.UuidValue? createdByUserId,
    String? createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Challenge',
      if (id != null) 'id': id,
      'roomId': roomId,
      'title': title,
      'description': description,
      'priority': priority.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'createdByUserId': createdByUserId.toJson(),
      'createdByName': createdByName,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Challenge',
      if (id != null) 'id': id,
      'roomId': roomId,
      'title': title,
      'description': description,
      'priority': priority.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'createdByUserId': createdByUserId.toJson(),
      'createdByName': createdByName,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ChallengeInclude include() {
    return ChallengeInclude._();
  }

  static ChallengeIncludeList includeList({
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    ChallengeInclude? include,
  }) {
    return ChallengeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChallengeImpl extends Challenge {
  _ChallengeImpl({
    int? id,
    required int roomId,
    required String title,
    required String description,
    _i5hi2tep.PriorityLevel? priority,
    DateTime? deadline,
    required _is.UuidValue createdByUserId,
    required String createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         title: title,
         description: description,
         priority: priority,
         deadline: deadline,
         createdByUserId: createdByUserId,
         createdByName: createdByName,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Challenge]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Challenge copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? title,
    String? description,
    _i5hi2tep.PriorityLevel? priority,
    DateTime? deadline = const _is.$UndefinedDateTime(),
    _is.UuidValue? createdByUserId,
    String? createdByName,
    _i79y6kyx.ChallengeStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Challenge(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      deadline: deadline is _is.UndefinedSentinel ? this.deadline : deadline,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      createdByName: createdByName ?? this.createdByName,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ChallengeUpdateTable extends _is.UpdateTable<ChallengeTable> {
  ChallengeUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_i5hi2tep.PriorityLevel, _i5hi2tep.PriorityLevel> priority(
    _i5hi2tep.PriorityLevel value,
  ) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> deadline(DateTime? value) =>
      _is.ColumnValue(
        table.deadline,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> createdByUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.createdByUserId,
    value,
  );

  _is.ColumnValue<String, String> createdByName(String value) =>
      _is.ColumnValue(
        table.createdByName,
        value,
      );

  _is.ColumnValue<_i79y6kyx.ChallengeStatus, _i79y6kyx.ChallengeStatus> status(
    _i79y6kyx.ChallengeStatus value,
  ) => _is.ColumnValue(
    table.status,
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

class ChallengeTable extends _is.Table<int?> {
  ChallengeTable({super.tableRelation}) : super(tableName: 'challenge') {
    updateTable = ChallengeUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    priority = _is.ColumnEnum(
      'priority',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    deadline = _is.ColumnDateTime(
      'deadline',
      this,
    );
    createdByUserId = _is.ColumnUuid(
      'createdByUserId',
      this,
    );
    createdByName = _is.ColumnString(
      'createdByName',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final ChallengeUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_i5hi2tep.PriorityLevel> priority;

  late final _is.ColumnDateTime deadline;

  late final _is.ColumnUuid createdByUserId;

  late final _is.ColumnString createdByName;

  late final _is.ColumnEnum<_i79y6kyx.ChallengeStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    title,
    description,
    priority,
    deadline,
    createdByUserId,
    createdByName,
    status,
    createdAt,
    updatedAt,
  ];
}

class ChallengeInclude extends _is.IncludeObject {
  ChallengeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Challenge.t;
}

class ChallengeIncludeList extends _is.IncludeList {
  ChallengeIncludeList._({
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Challenge.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Challenge.t;
}

class ChallengeRepository {
  const ChallengeRepository._();

  /// Returns a list of [Challenge]s matching the given query parameters.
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
  Future<List<Challenge>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Challenge>(
      where: where?.call(Challenge.t),
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Challenge]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Challenge.t`.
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
  _ida.Stream<List<Challenge>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Challenge>(
      where: where?.call(Challenge.t),
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Challenge] matching the given query parameters.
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
  Future<Challenge?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Challenge>(
      where: where?.call(Challenge.t),
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Challenge] by its [id] or null if no such row exists.
  Future<Challenge?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Challenge>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Challenge]s in the list and returns the inserted rows.
  ///
  /// The returned [Challenge]s will have their `id` fields set.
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
  Future<List<Challenge>> insert(
    _is.DatabaseSession session,
    List<Challenge> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Challenge>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Challenge] and returns the inserted row.
  ///
  /// The returned [Challenge] will have its `id` field set.
  Future<Challenge> insertRow(
    _is.DatabaseSession session,
    Challenge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Challenge>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Challenge]s in the list and returns the resulting rows.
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
  /// The returned [Challenge]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Challenge>> upsert(
    _is.DatabaseSession session,
    List<Challenge> rows, {
    required _is.ColumnSelections<ChallengeTable> conflictColumns,
    _is.ColumnSelections<ChallengeTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Challenge>(
      rows,
      conflictColumns: conflictColumns(Challenge.t),
      updateColumns: updateColumns?.call(Challenge.t),
      updateWhere: updateWhere?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Challenge] and returns the resulting row.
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
  /// The returned [Challenge] will have its `id` field set.
  Future<Challenge?> upsertRow(
    _is.DatabaseSession session,
    Challenge row, {
    required _is.ColumnSelections<ChallengeTable> conflictColumns,
    _is.ColumnSelections<ChallengeTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Challenge>(
      row,
      conflictColumns: conflictColumns(Challenge.t),
      updateColumns: updateColumns?.call(Challenge.t),
      updateWhere: updateWhere?.call(Challenge.t),
      transaction: transaction,
    );
  }

  /// Updates all [Challenge]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Challenge>> update(
    _is.DatabaseSession session,
    List<Challenge> rows, {
    _is.ColumnSelections<ChallengeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Challenge>(
      rows,
      columns: columns?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Challenge]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Challenge> updateRow(
    _is.DatabaseSession session,
    Challenge row, {
    _is.ColumnSelections<ChallengeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Challenge>(
      row,
      columns: columns?.call(Challenge.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Challenge] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Challenge?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ChallengeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Challenge>(
      id,
      columnValues: columnValues(Challenge.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Challenge]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Challenge>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ChallengeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ChallengeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Challenge>(
      columnValues: columnValues(Challenge.t.updateTable),
      where: where(Challenge.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Challenge]s in the list and returns the deleted rows.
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
  Future<List<Challenge>> delete(
    _is.DatabaseSession session,
    List<Challenge> rows, {
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Challenge>(
      rows,
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Challenge].
  Future<Challenge> deleteRow(
    _is.DatabaseSession session,
    Challenge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Challenge>(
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
  Future<List<Challenge>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeTable> where,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Challenge>(
      where: where(Challenge.t),
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Challenge>(
      where: where?.call(Challenge.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Challenge] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Challenge>(
      where: where(Challenge.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
