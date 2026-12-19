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
import 'decision_status.dart' as _i72t5pn0;

abstract class Decision
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Decision._({
    this.id,
    required this.roomId,
    this.challengeId,
    this.votingSessionId,
    this.winningIdeaId,
    required this.title,
    required this.summary,
    _i72t5pn0.DecisionStatus? status,
    this.decidedByUserId,
    this.decidedByName,
    this.rationale,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    this.decidedAt,
  }) : status = status ?? _i72t5pn0.DecisionStatus.pending,
       totalVotesSnapshot = totalVotesSnapshot ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory Decision({
    int? id,
    required int roomId,
    int? challengeId,
    int? votingSessionId,
    int? winningIdeaId,
    required String title,
    required String summary,
    _i72t5pn0.DecisionStatus? status,
    _is.UuidValue? decidedByUserId,
    String? decidedByName,
    String? rationale,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) = _DecisionImpl;

  factory Decision.fromJson(Map<String, dynamic> jsonSerialization) {
    return Decision(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      challengeId: jsonSerialization['challengeId'] as int?,
      votingSessionId: jsonSerialization['votingSessionId'] as int?,
      winningIdeaId: jsonSerialization['winningIdeaId'] as int?,
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i72t5pn0.DecisionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      decidedByUserId: jsonSerialization['decidedByUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['decidedByUserId'],
            ),
      decidedByName: jsonSerialization['decidedByName'] as String?,
      rationale: jsonSerialization['rationale'] as String?,
      totalVotesSnapshot: jsonSerialization['totalVotesSnapshot'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      decidedAt: jsonSerialization['decidedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['decidedAt']),
    );
  }

  static final t = DecisionTable();

  static const db = DecisionRepository._();

  @override
  int? id;

  int roomId;

  int? challengeId;

  int? votingSessionId;

  int? winningIdeaId;

  String title;

  String summary;

  _i72t5pn0.DecisionStatus status;

  _is.UuidValue? decidedByUserId;

  String? decidedByName;

  String? rationale;

  int totalVotesSnapshot;

  DateTime createdAt;

  DateTime? decidedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Decision]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Decision copyWith({
    int? id,
    int? roomId,
    int? challengeId,
    int? votingSessionId,
    int? winningIdeaId,
    String? title,
    String? summary,
    _i72t5pn0.DecisionStatus? status,
    _is.UuidValue? decidedByUserId = const _is.$UndefinedUuidValue(),
    String? decidedByName,
    String? rationale,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    DateTime? decidedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Decision',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      if (votingSessionId != null) 'votingSessionId': votingSessionId,
      if (winningIdeaId != null) 'winningIdeaId': winningIdeaId,
      'title': title,
      'summary': summary,
      'status': status.toJson(),
      if (decidedByUserId != null) 'decidedByUserId': decidedByUserId?.toJson(),
      if (decidedByName != null) 'decidedByName': decidedByName,
      if (rationale != null) 'rationale': rationale,
      'totalVotesSnapshot': totalVotesSnapshot,
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Decision',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (challengeId != null) 'challengeId': challengeId,
      if (votingSessionId != null) 'votingSessionId': votingSessionId,
      if (winningIdeaId != null) 'winningIdeaId': winningIdeaId,
      'title': title,
      'summary': summary,
      'status': status.toJson(),
      if (decidedByUserId != null) 'decidedByUserId': decidedByUserId?.toJson(),
      if (decidedByName != null) 'decidedByName': decidedByName,
      if (rationale != null) 'rationale': rationale,
      'totalVotesSnapshot': totalVotesSnapshot,
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  static DecisionInclude include() {
    return DecisionInclude._();
  }

  static DecisionIncludeList includeList({
    _is.WhereExpressionBuilder<DecisionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecisionTable>? orderBy,
    _is.OrderByListBuilder<DecisionTable>? orderByList,
    DecisionInclude? include,
  }) {
    return DecisionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Decision.t),
      orderByList: orderByList?.call(Decision.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DecisionImpl extends Decision {
  _DecisionImpl({
    int? id,
    required int roomId,
    int? challengeId,
    int? votingSessionId,
    int? winningIdeaId,
    required String title,
    required String summary,
    _i72t5pn0.DecisionStatus? status,
    _is.UuidValue? decidedByUserId,
    String? decidedByName,
    String? rationale,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         challengeId: challengeId,
         votingSessionId: votingSessionId,
         winningIdeaId: winningIdeaId,
         title: title,
         summary: summary,
         status: status,
         decidedByUserId: decidedByUserId,
         decidedByName: decidedByName,
         rationale: rationale,
         totalVotesSnapshot: totalVotesSnapshot,
         createdAt: createdAt,
         decidedAt: decidedAt,
       );

  /// Returns a shallow copy of this [Decision]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Decision copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? challengeId = _Undefined,
    Object? votingSessionId = _Undefined,
    Object? winningIdeaId = _Undefined,
    String? title,
    String? summary,
    _i72t5pn0.DecisionStatus? status,
    _is.UuidValue? decidedByUserId = const _is.$UndefinedUuidValue(),
    Object? decidedByName = _Undefined,
    Object? rationale = _Undefined,
    int? totalVotesSnapshot,
    DateTime? createdAt,
    DateTime? decidedAt = const _is.$UndefinedDateTime(),
  }) {
    return Decision(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      challengeId: challengeId is int? ? challengeId : this.challengeId,
      votingSessionId: votingSessionId is int?
          ? votingSessionId
          : this.votingSessionId,
      winningIdeaId: winningIdeaId is int? ? winningIdeaId : this.winningIdeaId,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      status: status ?? this.status,
      decidedByUserId: decidedByUserId is _is.UndefinedSentinel
          ? this.decidedByUserId
          : decidedByUserId,
      decidedByName: decidedByName is String?
          ? decidedByName
          : this.decidedByName,
      rationale: rationale is String? ? rationale : this.rationale,
      totalVotesSnapshot: totalVotesSnapshot ?? this.totalVotesSnapshot,
      createdAt: createdAt ?? this.createdAt,
      decidedAt: decidedAt is _is.UndefinedSentinel
          ? this.decidedAt
          : decidedAt,
    );
  }
}

class DecisionUpdateTable extends _is.UpdateTable<DecisionTable> {
  DecisionUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> challengeId(int? value) => _is.ColumnValue(
    table.challengeId,
    value,
  );

  _is.ColumnValue<int, int> votingSessionId(int? value) => _is.ColumnValue(
    table.votingSessionId,
    value,
  );

  _is.ColumnValue<int, int> winningIdeaId(int? value) => _is.ColumnValue(
    table.winningIdeaId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<_i72t5pn0.DecisionStatus, _i72t5pn0.DecisionStatus> status(
    _i72t5pn0.DecisionStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> decidedByUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.decidedByUserId,
    value,
  );

  _is.ColumnValue<String, String> decidedByName(String? value) =>
      _is.ColumnValue(
        table.decidedByName,
        value,
      );

  _is.ColumnValue<String, String> rationale(String? value) => _is.ColumnValue(
    table.rationale,
    value,
  );

  _is.ColumnValue<int, int> totalVotesSnapshot(int value) => _is.ColumnValue(
    table.totalVotesSnapshot,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> decidedAt(DateTime? value) =>
      _is.ColumnValue(
        table.decidedAt,
        value,
      );
}

class DecisionTable extends _is.Table<int?> {
  DecisionTable({super.tableRelation}) : super(tableName: 'decision') {
    updateTable = DecisionUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    challengeId = _is.ColumnInt(
      'challengeId',
      this,
    );
    votingSessionId = _is.ColumnInt(
      'votingSessionId',
      this,
    );
    winningIdeaId = _is.ColumnInt(
      'winningIdeaId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    decidedByUserId = _is.ColumnUuid(
      'decidedByUserId',
      this,
    );
    decidedByName = _is.ColumnString(
      'decidedByName',
      this,
    );
    rationale = _is.ColumnString(
      'rationale',
      this,
    );
    totalVotesSnapshot = _is.ColumnInt(
      'totalVotesSnapshot',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    decidedAt = _is.ColumnDateTime(
      'decidedAt',
      this,
    );
  }

  late final DecisionUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt challengeId;

  late final _is.ColumnInt votingSessionId;

  late final _is.ColumnInt winningIdeaId;

  late final _is.ColumnString title;

  late final _is.ColumnString summary;

  late final _is.ColumnEnum<_i72t5pn0.DecisionStatus> status;

  late final _is.ColumnUuid decidedByUserId;

  late final _is.ColumnString decidedByName;

  late final _is.ColumnString rationale;

  late final _is.ColumnInt totalVotesSnapshot;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime decidedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    challengeId,
    votingSessionId,
    winningIdeaId,
    title,
    summary,
    status,
    decidedByUserId,
    decidedByName,
    rationale,
    totalVotesSnapshot,
    createdAt,
    decidedAt,
  ];
}

class DecisionInclude extends _is.IncludeObject {
  DecisionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Decision.t;
}

class DecisionIncludeList extends _is.IncludeList {
  DecisionIncludeList._({
    _is.WhereExpressionBuilder<DecisionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Decision.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Decision.t;
}

class DecisionRepository {
  const DecisionRepository._();

  /// Returns a list of [Decision]s matching the given query parameters.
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
  Future<List<Decision>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecisionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecisionTable>? orderBy,
    _is.OrderByListBuilder<DecisionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Decision>(
      where: where?.call(Decision.t),
      orderBy: orderBy?.call(Decision.t),
      orderByList: orderByList?.call(Decision.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Decision]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Decision.t`.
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
  _ida.Stream<List<Decision>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecisionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecisionTable>? orderBy,
    _is.OrderByListBuilder<DecisionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Decision>(
      where: where?.call(Decision.t),
      orderBy: orderBy?.call(Decision.t),
      orderByList: orderByList?.call(Decision.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Decision] matching the given query parameters.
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
  Future<Decision?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecisionTable>? where,
    int? offset,
    _is.OrderByBuilder<DecisionTable>? orderBy,
    _is.OrderByListBuilder<DecisionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Decision>(
      where: where?.call(Decision.t),
      orderBy: orderBy?.call(Decision.t),
      orderByList: orderByList?.call(Decision.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Decision] by its [id] or null if no such row exists.
  Future<Decision?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Decision>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Decision]s in the list and returns the inserted rows.
  ///
  /// The returned [Decision]s will have their `id` fields set.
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
  Future<List<Decision>> insert(
    _is.DatabaseSession session,
    List<Decision> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Decision>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Decision] and returns the inserted row.
  ///
  /// The returned [Decision] will have its `id` field set.
  Future<Decision> insertRow(
    _is.DatabaseSession session,
    Decision row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Decision>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Decision]s in the list and returns the resulting rows.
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
  /// The returned [Decision]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Decision>> upsert(
    _is.DatabaseSession session,
    List<Decision> rows, {
    required _is.ColumnSelections<DecisionTable> conflictColumns,
    _is.ColumnSelections<DecisionTable>? updateColumns,
    _is.WhereExpressionBuilder<DecisionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Decision>(
      rows,
      conflictColumns: conflictColumns(Decision.t),
      updateColumns: updateColumns?.call(Decision.t),
      updateWhere: updateWhere?.call(Decision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Decision] and returns the resulting row.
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
  /// The returned [Decision] will have its `id` field set.
  Future<Decision?> upsertRow(
    _is.DatabaseSession session,
    Decision row, {
    required _is.ColumnSelections<DecisionTable> conflictColumns,
    _is.ColumnSelections<DecisionTable>? updateColumns,
    _is.WhereExpressionBuilder<DecisionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Decision>(
      row,
      conflictColumns: conflictColumns(Decision.t),
      updateColumns: updateColumns?.call(Decision.t),
      updateWhere: updateWhere?.call(Decision.t),
      transaction: transaction,
    );
  }

  /// Updates all [Decision]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Decision>> update(
    _is.DatabaseSession session,
    List<Decision> rows, {
    _is.ColumnSelections<DecisionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Decision>(
      rows,
      columns: columns?.call(Decision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Decision]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Decision> updateRow(
    _is.DatabaseSession session,
    Decision row, {
    _is.ColumnSelections<DecisionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Decision>(
      row,
      columns: columns?.call(Decision.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Decision] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Decision?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DecisionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Decision>(
      id,
      columnValues: columnValues(Decision.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Decision]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Decision>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DecisionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DecisionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DecisionTable>? orderBy,
    _is.OrderByListBuilder<DecisionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Decision>(
      columnValues: columnValues(Decision.t.updateTable),
      where: where(Decision.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Decision.t),
      orderByList: orderByList?.call(Decision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Decision]s in the list and returns the deleted rows.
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
  Future<List<Decision>> delete(
    _is.DatabaseSession session,
    List<Decision> rows, {
    _is.OrderByBuilder<DecisionTable>? orderBy,
    _is.OrderByListBuilder<DecisionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Decision>(
      rows,
      orderBy: orderBy?.call(Decision.t),
      orderByList: orderByList?.call(Decision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Decision].
  Future<Decision> deleteRow(
    _is.DatabaseSession session,
    Decision row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Decision>(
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
  Future<List<Decision>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecisionTable> where,
    _is.OrderByBuilder<DecisionTable>? orderBy,
    _is.OrderByListBuilder<DecisionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Decision>(
      where: where(Decision.t),
      orderBy: orderBy?.call(Decision.t),
      orderByList: orderByList?.call(Decision.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DecisionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Decision>(
      where: where?.call(Decision.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Decision] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DecisionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Decision>(
      where: where(Decision.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
