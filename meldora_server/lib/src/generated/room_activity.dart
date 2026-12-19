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

abstract class RoomActivity
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RoomActivity._({
    this.id,
    required this.roomId,
    this.actorUserId,
    required this.actorName,
    required this.eventType,
    required this.summary,
    this.entityType,
    this.entityId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RoomActivity({
    int? id,
    required int roomId,
    _is.UuidValue? actorUserId,
    required String actorName,
    required String eventType,
    required String summary,
    String? entityType,
    String? entityId,
    DateTime? createdAt,
  }) = _RoomActivityImpl;

  factory RoomActivity.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomActivity(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      actorUserId: jsonSerialization['actorUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['actorUserId'],
            ),
      actorName: jsonSerialization['actorName'] as String,
      eventType: jsonSerialization['eventType'] as String,
      summary: jsonSerialization['summary'] as String,
      entityType: jsonSerialization['entityType'] as String?,
      entityId: jsonSerialization['entityId'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RoomActivityTable();

  static const db = RoomActivityRepository._();

  @override
  int? id;

  int roomId;

  _is.UuidValue? actorUserId;

  String actorName;

  String eventType;

  String summary;

  String? entityType;

  String? entityId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoomActivity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomActivity copyWith({
    int? id,
    int? roomId,
    _is.UuidValue? actorUserId = const _is.$UndefinedUuidValue(),
    String? actorName,
    String? eventType,
    String? summary,
    String? entityType,
    String? entityId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomActivity',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (actorUserId != null) 'actorUserId': actorUserId?.toJson(),
      'actorName': actorName,
      'eventType': eventType,
      'summary': summary,
      if (entityType != null) 'entityType': entityType,
      if (entityId != null) 'entityId': entityId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomActivity',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (actorUserId != null) 'actorUserId': actorUserId?.toJson(),
      'actorName': actorName,
      'eventType': eventType,
      'summary': summary,
      if (entityType != null) 'entityType': entityType,
      if (entityId != null) 'entityId': entityId,
      'createdAt': createdAt.toJson(),
    };
  }

  static RoomActivityInclude include() {
    return RoomActivityInclude._();
  }

  static RoomActivityIncludeList includeList({
    _is.WhereExpressionBuilder<RoomActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomActivityTable>? orderBy,
    _is.OrderByListBuilder<RoomActivityTable>? orderByList,
    RoomActivityInclude? include,
  }) {
    return RoomActivityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomActivity.t),
      orderByList: orderByList?.call(RoomActivity.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomActivityImpl extends RoomActivity {
  _RoomActivityImpl({
    int? id,
    required int roomId,
    _is.UuidValue? actorUserId,
    required String actorName,
    required String eventType,
    required String summary,
    String? entityType,
    String? entityId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         actorUserId: actorUserId,
         actorName: actorName,
         eventType: eventType,
         summary: summary,
         entityType: entityType,
         entityId: entityId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RoomActivity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomActivity copyWith({
    Object? id = _Undefined,
    int? roomId,
    _is.UuidValue? actorUserId = const _is.$UndefinedUuidValue(),
    String? actorName,
    String? eventType,
    String? summary,
    Object? entityType = _Undefined,
    Object? entityId = _Undefined,
    DateTime? createdAt,
  }) {
    return RoomActivity(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      actorUserId: actorUserId is _is.UndefinedSentinel
          ? this.actorUserId
          : actorUserId,
      actorName: actorName ?? this.actorName,
      eventType: eventType ?? this.eventType,
      summary: summary ?? this.summary,
      entityType: entityType is String? ? entityType : this.entityType,
      entityId: entityId is String? ? entityId : this.entityId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RoomActivityUpdateTable extends _is.UpdateTable<RoomActivityTable> {
  RoomActivityUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> actorUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.actorUserId,
    value,
  );

  _is.ColumnValue<String, String> actorName(String value) => _is.ColumnValue(
    table.actorName,
    value,
  );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> entityType(String? value) => _is.ColumnValue(
    table.entityType,
    value,
  );

  _is.ColumnValue<String, String> entityId(String? value) => _is.ColumnValue(
    table.entityId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RoomActivityTable extends _is.Table<int?> {
  RoomActivityTable({super.tableRelation}) : super(tableName: 'room_activity') {
    updateTable = RoomActivityUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    actorUserId = _is.ColumnUuid(
      'actorUserId',
      this,
    );
    actorName = _is.ColumnString(
      'actorName',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    entityType = _is.ColumnString(
      'entityType',
      this,
    );
    entityId = _is.ColumnString(
      'entityId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RoomActivityUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnUuid actorUserId;

  late final _is.ColumnString actorName;

  late final _is.ColumnString eventType;

  late final _is.ColumnString summary;

  late final _is.ColumnString entityType;

  late final _is.ColumnString entityId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    actorUserId,
    actorName,
    eventType,
    summary,
    entityType,
    entityId,
    createdAt,
  ];
}

class RoomActivityInclude extends _is.IncludeObject {
  RoomActivityInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RoomActivity.t;
}

class RoomActivityIncludeList extends _is.IncludeList {
  RoomActivityIncludeList._({
    _is.WhereExpressionBuilder<RoomActivityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoomActivity.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoomActivity.t;
}

class RoomActivityRepository {
  const RoomActivityRepository._();

  /// Returns a list of [RoomActivity]s matching the given query parameters.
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
  Future<List<RoomActivity>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomActivityTable>? orderBy,
    _is.OrderByListBuilder<RoomActivityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoomActivity>(
      where: where?.call(RoomActivity.t),
      orderBy: orderBy?.call(RoomActivity.t),
      orderByList: orderByList?.call(RoomActivity.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RoomActivity]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RoomActivity.t`.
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
  _ida.Stream<List<RoomActivity>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomActivityTable>? orderBy,
    _is.OrderByListBuilder<RoomActivityTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RoomActivity>(
      where: where?.call(RoomActivity.t),
      orderBy: orderBy?.call(RoomActivity.t),
      orderByList: orderByList?.call(RoomActivity.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RoomActivity] matching the given query parameters.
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
  Future<RoomActivity?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomActivityTable>? where,
    int? offset,
    _is.OrderByBuilder<RoomActivityTable>? orderBy,
    _is.OrderByListBuilder<RoomActivityTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoomActivity>(
      where: where?.call(RoomActivity.t),
      orderBy: orderBy?.call(RoomActivity.t),
      orderByList: orderByList?.call(RoomActivity.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoomActivity] by its [id] or null if no such row exists.
  Future<RoomActivity?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoomActivity>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoomActivity]s in the list and returns the inserted rows.
  ///
  /// The returned [RoomActivity]s will have their `id` fields set.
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
  Future<List<RoomActivity>> insert(
    _is.DatabaseSession session,
    List<RoomActivity> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoomActivity>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoomActivity] and returns the inserted row.
  ///
  /// The returned [RoomActivity] will have its `id` field set.
  Future<RoomActivity> insertRow(
    _is.DatabaseSession session,
    RoomActivity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoomActivity>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoomActivity]s in the list and returns the resulting rows.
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
  /// The returned [RoomActivity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomActivity>> upsert(
    _is.DatabaseSession session,
    List<RoomActivity> rows, {
    required _is.ColumnSelections<RoomActivityTable> conflictColumns,
    _is.ColumnSelections<RoomActivityTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomActivityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoomActivity>(
      rows,
      conflictColumns: conflictColumns(RoomActivity.t),
      updateColumns: updateColumns?.call(RoomActivity.t),
      updateWhere: updateWhere?.call(RoomActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoomActivity] and returns the resulting row.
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
  /// The returned [RoomActivity] will have its `id` field set.
  Future<RoomActivity?> upsertRow(
    _is.DatabaseSession session,
    RoomActivity row, {
    required _is.ColumnSelections<RoomActivityTable> conflictColumns,
    _is.ColumnSelections<RoomActivityTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomActivityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoomActivity>(
      row,
      conflictColumns: conflictColumns(RoomActivity.t),
      updateColumns: updateColumns?.call(RoomActivity.t),
      updateWhere: updateWhere?.call(RoomActivity.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoomActivity]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomActivity>> update(
    _is.DatabaseSession session,
    List<RoomActivity> rows, {
    _is.ColumnSelections<RoomActivityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoomActivity>(
      rows,
      columns: columns?.call(RoomActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoomActivity]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoomActivity> updateRow(
    _is.DatabaseSession session,
    RoomActivity row, {
    _is.ColumnSelections<RoomActivityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoomActivity>(
      row,
      columns: columns?.call(RoomActivity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoomActivity] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoomActivity?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoomActivityUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoomActivity>(
      id,
      columnValues: columnValues(RoomActivity.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoomActivity]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomActivity>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoomActivityUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RoomActivityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomActivityTable>? orderBy,
    _is.OrderByListBuilder<RoomActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoomActivity>(
      columnValues: columnValues(RoomActivity.t.updateTable),
      where: where(RoomActivity.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomActivity.t),
      orderByList: orderByList?.call(RoomActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoomActivity]s in the list and returns the deleted rows.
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
  Future<List<RoomActivity>> delete(
    _is.DatabaseSession session,
    List<RoomActivity> rows, {
    _is.OrderByBuilder<RoomActivityTable>? orderBy,
    _is.OrderByListBuilder<RoomActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoomActivity>(
      rows,
      orderBy: orderBy?.call(RoomActivity.t),
      orderByList: orderByList?.call(RoomActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoomActivity].
  Future<RoomActivity> deleteRow(
    _is.DatabaseSession session,
    RoomActivity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoomActivity>(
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
  Future<List<RoomActivity>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomActivityTable> where,
    _is.OrderByBuilder<RoomActivityTable>? orderBy,
    _is.OrderByListBuilder<RoomActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoomActivity>(
      where: where(RoomActivity.t),
      orderBy: orderBy?.call(RoomActivity.t),
      orderByList: orderByList?.call(RoomActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomActivityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoomActivity>(
      where: where?.call(RoomActivity.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoomActivity] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomActivityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoomActivity>(
      where: where(RoomActivity.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
