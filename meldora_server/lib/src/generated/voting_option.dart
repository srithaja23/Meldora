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

abstract class VotingOption
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VotingOption._({
    this.id,
    required this.votingSessionId,
    this.ideaId,
    required this.label,
    this.description,
    int? voteCount,
    int? displayOrder,
  }) : voteCount = voteCount ?? 0,
       displayOrder = displayOrder ?? 0;

  factory VotingOption({
    int? id,
    required int votingSessionId,
    int? ideaId,
    required String label,
    String? description,
    int? voteCount,
    int? displayOrder,
  }) = _VotingOptionImpl;

  factory VotingOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return VotingOption(
      id: jsonSerialization['id'] as int?,
      votingSessionId: jsonSerialization['votingSessionId'] as int,
      ideaId: jsonSerialization['ideaId'] as int?,
      label: jsonSerialization['label'] as String,
      description: jsonSerialization['description'] as String?,
      voteCount: jsonSerialization['voteCount'] as int?,
      displayOrder: jsonSerialization['displayOrder'] as int?,
    );
  }

  static final t = VotingOptionTable();

  static const db = VotingOptionRepository._();

  @override
  int? id;

  int votingSessionId;

  int? ideaId;

  String label;

  String? description;

  int voteCount;

  int displayOrder;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VotingOption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VotingOption copyWith({
    int? id,
    int? votingSessionId,
    int? ideaId,
    String? label,
    String? description,
    int? voteCount,
    int? displayOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VotingOption',
      if (id != null) 'id': id,
      'votingSessionId': votingSessionId,
      if (ideaId != null) 'ideaId': ideaId,
      'label': label,
      if (description != null) 'description': description,
      'voteCount': voteCount,
      'displayOrder': displayOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VotingOption',
      if (id != null) 'id': id,
      'votingSessionId': votingSessionId,
      if (ideaId != null) 'ideaId': ideaId,
      'label': label,
      if (description != null) 'description': description,
      'voteCount': voteCount,
      'displayOrder': displayOrder,
    };
  }

  static VotingOptionInclude include() {
    return VotingOptionInclude._();
  }

  static VotingOptionIncludeList includeList({
    _is.WhereExpressionBuilder<VotingOptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VotingOptionTable>? orderBy,
    _is.OrderByListBuilder<VotingOptionTable>? orderByList,
    VotingOptionInclude? include,
  }) {
    return VotingOptionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VotingOption.t),
      orderByList: orderByList?.call(VotingOption.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VotingOptionImpl extends VotingOption {
  _VotingOptionImpl({
    int? id,
    required int votingSessionId,
    int? ideaId,
    required String label,
    String? description,
    int? voteCount,
    int? displayOrder,
  }) : super._(
         id: id,
         votingSessionId: votingSessionId,
         ideaId: ideaId,
         label: label,
         description: description,
         voteCount: voteCount,
         displayOrder: displayOrder,
       );

  /// Returns a shallow copy of this [VotingOption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VotingOption copyWith({
    Object? id = _Undefined,
    int? votingSessionId,
    Object? ideaId = _Undefined,
    String? label,
    Object? description = _Undefined,
    int? voteCount,
    int? displayOrder,
  }) {
    return VotingOption(
      id: id is int? ? id : this.id,
      votingSessionId: votingSessionId ?? this.votingSessionId,
      ideaId: ideaId is int? ? ideaId : this.ideaId,
      label: label ?? this.label,
      description: description is String? ? description : this.description,
      voteCount: voteCount ?? this.voteCount,
      displayOrder: displayOrder ?? this.displayOrder,
    );
  }
}

class VotingOptionUpdateTable extends _is.UpdateTable<VotingOptionTable> {
  VotingOptionUpdateTable(super.table);

  _is.ColumnValue<int, int> votingSessionId(int value) => _is.ColumnValue(
    table.votingSessionId,
    value,
  );

  _is.ColumnValue<int, int> ideaId(int? value) => _is.ColumnValue(
    table.ideaId,
    value,
  );

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
    table.label,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> voteCount(int value) => _is.ColumnValue(
    table.voteCount,
    value,
  );

  _is.ColumnValue<int, int> displayOrder(int value) => _is.ColumnValue(
    table.displayOrder,
    value,
  );
}

class VotingOptionTable extends _is.Table<int?> {
  VotingOptionTable({super.tableRelation}) : super(tableName: 'voting_option') {
    updateTable = VotingOptionUpdateTable(this);
    votingSessionId = _is.ColumnInt(
      'votingSessionId',
      this,
    );
    ideaId = _is.ColumnInt(
      'ideaId',
      this,
    );
    label = _is.ColumnString(
      'label',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    voteCount = _is.ColumnInt(
      'voteCount',
      this,
      hasDefault: true,
    );
    displayOrder = _is.ColumnInt(
      'displayOrder',
      this,
      hasDefault: true,
    );
  }

  late final VotingOptionUpdateTable updateTable;

  late final _is.ColumnInt votingSessionId;

  late final _is.ColumnInt ideaId;

  late final _is.ColumnString label;

  late final _is.ColumnString description;

  late final _is.ColumnInt voteCount;

  late final _is.ColumnInt displayOrder;

  @override
  List<_is.Column> get columns => [
    id,
    votingSessionId,
    ideaId,
    label,
    description,
    voteCount,
    displayOrder,
  ];
}

class VotingOptionInclude extends _is.IncludeObject {
  VotingOptionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VotingOption.t;
}

class VotingOptionIncludeList extends _is.IncludeList {
  VotingOptionIncludeList._({
    _is.WhereExpressionBuilder<VotingOptionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VotingOption.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VotingOption.t;
}

class VotingOptionRepository {
  const VotingOptionRepository._();

  /// Returns a list of [VotingOption]s matching the given query parameters.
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
  Future<List<VotingOption>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VotingOptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VotingOptionTable>? orderBy,
    _is.OrderByListBuilder<VotingOptionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VotingOption>(
      where: where?.call(VotingOption.t),
      orderBy: orderBy?.call(VotingOption.t),
      orderByList: orderByList?.call(VotingOption.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VotingOption]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VotingOption.t`.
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
  _ida.Stream<List<VotingOption>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VotingOptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VotingOptionTable>? orderBy,
    _is.OrderByListBuilder<VotingOptionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VotingOption>(
      where: where?.call(VotingOption.t),
      orderBy: orderBy?.call(VotingOption.t),
      orderByList: orderByList?.call(VotingOption.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VotingOption] matching the given query parameters.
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
  Future<VotingOption?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VotingOptionTable>? where,
    int? offset,
    _is.OrderByBuilder<VotingOptionTable>? orderBy,
    _is.OrderByListBuilder<VotingOptionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VotingOption>(
      where: where?.call(VotingOption.t),
      orderBy: orderBy?.call(VotingOption.t),
      orderByList: orderByList?.call(VotingOption.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VotingOption] by its [id] or null if no such row exists.
  Future<VotingOption?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VotingOption>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VotingOption]s in the list and returns the inserted rows.
  ///
  /// The returned [VotingOption]s will have their `id` fields set.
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
  Future<List<VotingOption>> insert(
    _is.DatabaseSession session,
    List<VotingOption> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VotingOption>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VotingOption] and returns the inserted row.
  ///
  /// The returned [VotingOption] will have its `id` field set.
  Future<VotingOption> insertRow(
    _is.DatabaseSession session,
    VotingOption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VotingOption>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VotingOption]s in the list and returns the resulting rows.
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
  /// The returned [VotingOption]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VotingOption>> upsert(
    _is.DatabaseSession session,
    List<VotingOption> rows, {
    required _is.ColumnSelections<VotingOptionTable> conflictColumns,
    _is.ColumnSelections<VotingOptionTable>? updateColumns,
    _is.WhereExpressionBuilder<VotingOptionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VotingOption>(
      rows,
      conflictColumns: conflictColumns(VotingOption.t),
      updateColumns: updateColumns?.call(VotingOption.t),
      updateWhere: updateWhere?.call(VotingOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VotingOption] and returns the resulting row.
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
  /// The returned [VotingOption] will have its `id` field set.
  Future<VotingOption?> upsertRow(
    _is.DatabaseSession session,
    VotingOption row, {
    required _is.ColumnSelections<VotingOptionTable> conflictColumns,
    _is.ColumnSelections<VotingOptionTable>? updateColumns,
    _is.WhereExpressionBuilder<VotingOptionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VotingOption>(
      row,
      conflictColumns: conflictColumns(VotingOption.t),
      updateColumns: updateColumns?.call(VotingOption.t),
      updateWhere: updateWhere?.call(VotingOption.t),
      transaction: transaction,
    );
  }

  /// Updates all [VotingOption]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VotingOption>> update(
    _is.DatabaseSession session,
    List<VotingOption> rows, {
    _is.ColumnSelections<VotingOptionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VotingOption>(
      rows,
      columns: columns?.call(VotingOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VotingOption]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VotingOption> updateRow(
    _is.DatabaseSession session,
    VotingOption row, {
    _is.ColumnSelections<VotingOptionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VotingOption>(
      row,
      columns: columns?.call(VotingOption.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VotingOption] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VotingOption?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VotingOptionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VotingOption>(
      id,
      columnValues: columnValues(VotingOption.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VotingOption]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VotingOption>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VotingOptionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VotingOptionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VotingOptionTable>? orderBy,
    _is.OrderByListBuilder<VotingOptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VotingOption>(
      columnValues: columnValues(VotingOption.t.updateTable),
      where: where(VotingOption.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VotingOption.t),
      orderByList: orderByList?.call(VotingOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VotingOption]s in the list and returns the deleted rows.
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
  Future<List<VotingOption>> delete(
    _is.DatabaseSession session,
    List<VotingOption> rows, {
    _is.OrderByBuilder<VotingOptionTable>? orderBy,
    _is.OrderByListBuilder<VotingOptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VotingOption>(
      rows,
      orderBy: orderBy?.call(VotingOption.t),
      orderByList: orderByList?.call(VotingOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VotingOption].
  Future<VotingOption> deleteRow(
    _is.DatabaseSession session,
    VotingOption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VotingOption>(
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
  Future<List<VotingOption>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VotingOptionTable> where,
    _is.OrderByBuilder<VotingOptionTable>? orderBy,
    _is.OrderByListBuilder<VotingOptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VotingOption>(
      where: where(VotingOption.t),
      orderBy: orderBy?.call(VotingOption.t),
      orderByList: orderByList?.call(VotingOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VotingOptionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VotingOption>(
      where: where?.call(VotingOption.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VotingOption] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VotingOptionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VotingOption>(
      where: where(VotingOption.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
