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
import 'voting_status.dart' as _i22m9cvy;
import 'voting_type.dart' as _ikit6tkm;

abstract class VotingSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VotingSession._({
    this.id,
    required this.roomId,
    this.challengeId,
    required this.title,
    required this.description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    this.deadline,
    required this.createdByUserId,
    DateTime? createdAt,
    this.closedAt,
  }) : votingType = votingType ?? _ikit6tkm.VotingType.singleChoice,
       isAnonymous = isAnonymous ?? false,
       status = status ?? _i22m9cvy.VotingStatus.open,
       createdAt = createdAt ?? DateTime.now();

  factory VotingSession({
    int? id,
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    DateTime? deadline,
    required _is.UuidValue createdByUserId,
    DateTime? createdAt,
    DateTime? closedAt,
  }) = _VotingSessionImpl;

  factory VotingSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return VotingSession(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      challengeId: jsonSerialization['challengeId'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      votingType: jsonSerialization['votingType'] == null
          ? null
          : _ikit6tkm.VotingType.fromJson(
              (jsonSerialization['votingType'] as String),
            ),
      isAnonymous: jsonSerialization['isAnonymous'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isAnonymous']),
      status: jsonSerialization['status'] == null
          ? null
          : _i22m9cvy.VotingStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      deadline: jsonSerialization['deadline'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['deadline']),
      createdByUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['createdByUserId'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      closedAt: jsonSerialization['closedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['closedAt']),
    );
  }

  static final t = VotingSessionTable();

  static const db = VotingSessionRepository._();

  @override
  int? id;

  int roomId;

  int? challengeId;

  String title;

  String description;

  _ikit6tkm.VotingType votingType;

  bool isAnonymous;

  _i22m9cvy.VotingStatus status;

  DateTime? deadline;

  _is.UuidValue createdByUserId;

  DateTime createdAt;

  DateTime? closedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VotingSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VotingSession copyWith({
    int? id,
    int? roomId,
    int? challengeId,
    String? title,
    String? description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    DateTime? deadline = const _is.$UndefinedDateTime(),
    _is.UuidValue? createdByUserId,
    DateTime? createdAt,
    DateTime? closedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VotingSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      'title': title,
      'description': description,
      'votingType': votingType.toJson(),
      'isAnonymous': isAnonymous,
      'status': status.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'createdByUserId': createdByUserId.toJson(),
      'createdAt': createdAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VotingSession',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      'title': title,
      'description': description,
      'votingType': votingType.toJson(),
      'isAnonymous': isAnonymous,
      'status': status.toJson(),
      if (deadline != null) 'deadline': deadline?.toJson(),
      'createdByUserId': createdByUserId.toJson(),
      'createdAt': createdAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
    };
  }

  static VotingSessionInclude include() {
    return VotingSessionInclude._();
  }

  static VotingSessionIncludeList includeList({
    _is.WhereExpressionBuilder<VotingSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VotingSessionTable>? orderBy,
    _is.OrderByListBuilder<VotingSessionTable>? orderByList,
    VotingSessionInclude? include,
  }) {
    return VotingSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VotingSession.t),
      orderByList: orderByList?.call(VotingSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VotingSessionImpl extends VotingSession {
  _VotingSessionImpl({
    int? id,
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    DateTime? deadline,
    required _is.UuidValue createdByUserId,
    DateTime? createdAt,
    DateTime? closedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         challengeId: challengeId,
         title: title,
         description: description,
         votingType: votingType,
         isAnonymous: isAnonymous,
         status: status,
         deadline: deadline,
         createdByUserId: createdByUserId,
         createdAt: createdAt,
         closedAt: closedAt,
       );

  /// Returns a shallow copy of this [VotingSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VotingSession copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? challengeId = _Undefined,
    String? title,
    String? description,
    _ikit6tkm.VotingType? votingType,
    bool? isAnonymous,
    _i22m9cvy.VotingStatus? status,
    DateTime? deadline = const _is.$UndefinedDateTime(),
    _is.UuidValue? createdByUserId,
    DateTime? createdAt,
    DateTime? closedAt = const _is.$UndefinedDateTime(),
  }) {
    return VotingSession(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      challengeId: challengeId is int? ? challengeId : this.challengeId,
      title: title ?? this.title,
      description: description ?? this.description,
      votingType: votingType ?? this.votingType,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      status: status ?? this.status,
      deadline: deadline is _is.UndefinedSentinel ? this.deadline : deadline,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      createdAt: createdAt ?? this.createdAt,
      closedAt: closedAt is _is.UndefinedSentinel ? this.closedAt : closedAt,
    );
  }
}

class VotingSessionUpdateTable extends _is.UpdateTable<VotingSessionTable> {
  VotingSessionUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> challengeId(int? value) => _is.ColumnValue(
    table.challengeId,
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

  _is.ColumnValue<_ikit6tkm.VotingType, _ikit6tkm.VotingType> votingType(
    _ikit6tkm.VotingType value,
  ) => _is.ColumnValue(
    table.votingType,
    value,
  );

  _is.ColumnValue<bool, bool> isAnonymous(bool value) => _is.ColumnValue(
    table.isAnonymous,
    value,
  );

  _is.ColumnValue<_i22m9cvy.VotingStatus, _i22m9cvy.VotingStatus> status(
    _i22m9cvy.VotingStatus value,
  ) => _is.ColumnValue(
    table.status,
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

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> closedAt(DateTime? value) =>
      _is.ColumnValue(
        table.closedAt,
        value,
      );
}

class VotingSessionTable extends _is.Table<int?> {
  VotingSessionTable({super.tableRelation})
    : super(tableName: 'voting_session') {
    updateTable = VotingSessionUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    challengeId = _is.ColumnInt(
      'challengeId',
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
    votingType = _is.ColumnEnum(
      'votingType',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    isAnonymous = _is.ColumnBool(
      'isAnonymous',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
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
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    closedAt = _is.ColumnDateTime(
      'closedAt',
      this,
    );
  }

  late final VotingSessionUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt challengeId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_ikit6tkm.VotingType> votingType;

  late final _is.ColumnBool isAnonymous;

  late final _is.ColumnEnum<_i22m9cvy.VotingStatus> status;

  late final _is.ColumnDateTime deadline;

  late final _is.ColumnUuid createdByUserId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime closedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    challengeId,
    title,
    description,
    votingType,
    isAnonymous,
    status,
    deadline,
    createdByUserId,
    createdAt,
    closedAt,
  ];
}

class VotingSessionInclude extends _is.IncludeObject {
  VotingSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VotingSession.t;
}

class VotingSessionIncludeList extends _is.IncludeList {
  VotingSessionIncludeList._({
    _is.WhereExpressionBuilder<VotingSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VotingSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VotingSession.t;
}

class VotingSessionRepository {
  const VotingSessionRepository._();

  /// Returns a list of [VotingSession]s matching the given query parameters.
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
  Future<List<VotingSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VotingSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VotingSessionTable>? orderBy,
    _is.OrderByListBuilder<VotingSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VotingSession>(
      where: where?.call(VotingSession.t),
      orderBy: orderBy?.call(VotingSession.t),
      orderByList: orderByList?.call(VotingSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VotingSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VotingSession.t`.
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
  _ida.Stream<List<VotingSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VotingSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VotingSessionTable>? orderBy,
    _is.OrderByListBuilder<VotingSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VotingSession>(
      where: where?.call(VotingSession.t),
      orderBy: orderBy?.call(VotingSession.t),
      orderByList: orderByList?.call(VotingSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VotingSession] matching the given query parameters.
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
  Future<VotingSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VotingSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<VotingSessionTable>? orderBy,
    _is.OrderByListBuilder<VotingSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VotingSession>(
      where: where?.call(VotingSession.t),
      orderBy: orderBy?.call(VotingSession.t),
      orderByList: orderByList?.call(VotingSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VotingSession] by its [id] or null if no such row exists.
  Future<VotingSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VotingSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VotingSession]s in the list and returns the inserted rows.
  ///
  /// The returned [VotingSession]s will have their `id` fields set.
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
  Future<List<VotingSession>> insert(
    _is.DatabaseSession session,
    List<VotingSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VotingSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VotingSession] and returns the inserted row.
  ///
  /// The returned [VotingSession] will have its `id` field set.
  Future<VotingSession> insertRow(
    _is.DatabaseSession session,
    VotingSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VotingSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VotingSession]s in the list and returns the resulting rows.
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
  /// The returned [VotingSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VotingSession>> upsert(
    _is.DatabaseSession session,
    List<VotingSession> rows, {
    required _is.ColumnSelections<VotingSessionTable> conflictColumns,
    _is.ColumnSelections<VotingSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<VotingSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VotingSession>(
      rows,
      conflictColumns: conflictColumns(VotingSession.t),
      updateColumns: updateColumns?.call(VotingSession.t),
      updateWhere: updateWhere?.call(VotingSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VotingSession] and returns the resulting row.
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
  /// The returned [VotingSession] will have its `id` field set.
  Future<VotingSession?> upsertRow(
    _is.DatabaseSession session,
    VotingSession row, {
    required _is.ColumnSelections<VotingSessionTable> conflictColumns,
    _is.ColumnSelections<VotingSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<VotingSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VotingSession>(
      row,
      conflictColumns: conflictColumns(VotingSession.t),
      updateColumns: updateColumns?.call(VotingSession.t),
      updateWhere: updateWhere?.call(VotingSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [VotingSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VotingSession>> update(
    _is.DatabaseSession session,
    List<VotingSession> rows, {
    _is.ColumnSelections<VotingSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VotingSession>(
      rows,
      columns: columns?.call(VotingSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VotingSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VotingSession> updateRow(
    _is.DatabaseSession session,
    VotingSession row, {
    _is.ColumnSelections<VotingSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VotingSession>(
      row,
      columns: columns?.call(VotingSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VotingSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VotingSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VotingSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VotingSession>(
      id,
      columnValues: columnValues(VotingSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VotingSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VotingSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VotingSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VotingSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VotingSessionTable>? orderBy,
    _is.OrderByListBuilder<VotingSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VotingSession>(
      columnValues: columnValues(VotingSession.t.updateTable),
      where: where(VotingSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VotingSession.t),
      orderByList: orderByList?.call(VotingSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VotingSession]s in the list and returns the deleted rows.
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
  Future<List<VotingSession>> delete(
    _is.DatabaseSession session,
    List<VotingSession> rows, {
    _is.OrderByBuilder<VotingSessionTable>? orderBy,
    _is.OrderByListBuilder<VotingSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VotingSession>(
      rows,
      orderBy: orderBy?.call(VotingSession.t),
      orderByList: orderByList?.call(VotingSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VotingSession].
  Future<VotingSession> deleteRow(
    _is.DatabaseSession session,
    VotingSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VotingSession>(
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
  Future<List<VotingSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VotingSessionTable> where,
    _is.OrderByBuilder<VotingSessionTable>? orderBy,
    _is.OrderByListBuilder<VotingSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VotingSession>(
      where: where(VotingSession.t),
      orderBy: orderBy?.call(VotingSession.t),
      orderByList: orderByList?.call(VotingSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VotingSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VotingSession>(
      where: where?.call(VotingSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VotingSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VotingSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VotingSession>(
      where: where(VotingSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
