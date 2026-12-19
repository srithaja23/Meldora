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

abstract class DiscussionMessage
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DiscussionMessage._({
    this.id,
    required this.roomId,
    this.ideaId,
    required this.authorUserId,
    required this.authorName,
    required this.content,
    bool? isAnnouncement,
    DateTime? createdAt,
  }) : isAnnouncement = isAnnouncement ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory DiscussionMessage({
    int? id,
    required int roomId,
    int? ideaId,
    required _is.UuidValue authorUserId,
    required String authorName,
    required String content,
    bool? isAnnouncement,
    DateTime? createdAt,
  }) = _DiscussionMessageImpl;

  factory DiscussionMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return DiscussionMessage(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      ideaId: jsonSerialization['ideaId'] as int?,
      authorUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authorUserId'],
      ),
      authorName: jsonSerialization['authorName'] as String,
      content: jsonSerialization['content'] as String,
      isAnnouncement: jsonSerialization['isAnnouncement'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isAnnouncement']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = DiscussionMessageTable();

  static const db = DiscussionMessageRepository._();

  @override
  int? id;

  int roomId;

  int? ideaId;

  _is.UuidValue authorUserId;

  String authorName;

  String content;

  bool isAnnouncement;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DiscussionMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DiscussionMessage copyWith({
    int? id,
    int? roomId,
    int? ideaId,
    _is.UuidValue? authorUserId,
    String? authorName,
    String? content,
    bool? isAnnouncement,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DiscussionMessage',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (ideaId != null) 'ideaId': ideaId,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'content': content,
      'isAnnouncement': isAnnouncement,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DiscussionMessage',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (ideaId != null) 'ideaId': ideaId,
      'authorUserId': authorUserId.toJson(),
      'authorName': authorName,
      'content': content,
      'isAnnouncement': isAnnouncement,
      'createdAt': createdAt.toJson(),
    };
  }

  static DiscussionMessageInclude include() {
    return DiscussionMessageInclude._();
  }

  static DiscussionMessageIncludeList includeList({
    _is.WhereExpressionBuilder<DiscussionMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DiscussionMessageTable>? orderBy,
    _is.OrderByListBuilder<DiscussionMessageTable>? orderByList,
    DiscussionMessageInclude? include,
  }) {
    return DiscussionMessageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DiscussionMessage.t),
      orderByList: orderByList?.call(DiscussionMessage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DiscussionMessageImpl extends DiscussionMessage {
  _DiscussionMessageImpl({
    int? id,
    required int roomId,
    int? ideaId,
    required _is.UuidValue authorUserId,
    required String authorName,
    required String content,
    bool? isAnnouncement,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         ideaId: ideaId,
         authorUserId: authorUserId,
         authorName: authorName,
         content: content,
         isAnnouncement: isAnnouncement,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DiscussionMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DiscussionMessage copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? ideaId = _Undefined,
    _is.UuidValue? authorUserId,
    String? authorName,
    String? content,
    bool? isAnnouncement,
    DateTime? createdAt,
  }) {
    return DiscussionMessage(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      ideaId: ideaId is int? ? ideaId : this.ideaId,
      authorUserId: authorUserId ?? this.authorUserId,
      authorName: authorName ?? this.authorName,
      content: content ?? this.content,
      isAnnouncement: isAnnouncement ?? this.isAnnouncement,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class DiscussionMessageUpdateTable
    extends _is.UpdateTable<DiscussionMessageTable> {
  DiscussionMessageUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> ideaId(int? value) => _is.ColumnValue(
    table.ideaId,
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

  _is.ColumnValue<bool, bool> isAnnouncement(bool value) => _is.ColumnValue(
    table.isAnnouncement,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class DiscussionMessageTable extends _is.Table<int?> {
  DiscussionMessageTable({super.tableRelation})
    : super(tableName: 'discussion_message') {
    updateTable = DiscussionMessageUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    ideaId = _is.ColumnInt(
      'ideaId',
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
    isAnnouncement = _is.ColumnBool(
      'isAnnouncement',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final DiscussionMessageUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt ideaId;

  late final _is.ColumnUuid authorUserId;

  late final _is.ColumnString authorName;

  late final _is.ColumnString content;

  late final _is.ColumnBool isAnnouncement;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    ideaId,
    authorUserId,
    authorName,
    content,
    isAnnouncement,
    createdAt,
  ];
}

class DiscussionMessageInclude extends _is.IncludeObject {
  DiscussionMessageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DiscussionMessage.t;
}

class DiscussionMessageIncludeList extends _is.IncludeList {
  DiscussionMessageIncludeList._({
    _is.WhereExpressionBuilder<DiscussionMessageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DiscussionMessage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DiscussionMessage.t;
}

class DiscussionMessageRepository {
  const DiscussionMessageRepository._();

  /// Returns a list of [DiscussionMessage]s matching the given query parameters.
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
  Future<List<DiscussionMessage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DiscussionMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DiscussionMessageTable>? orderBy,
    _is.OrderByListBuilder<DiscussionMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DiscussionMessage>(
      where: where?.call(DiscussionMessage.t),
      orderBy: orderBy?.call(DiscussionMessage.t),
      orderByList: orderByList?.call(DiscussionMessage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DiscussionMessage]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DiscussionMessage.t`.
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
  _ida.Stream<List<DiscussionMessage>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DiscussionMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DiscussionMessageTable>? orderBy,
    _is.OrderByListBuilder<DiscussionMessageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DiscussionMessage>(
      where: where?.call(DiscussionMessage.t),
      orderBy: orderBy?.call(DiscussionMessage.t),
      orderByList: orderByList?.call(DiscussionMessage.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DiscussionMessage] matching the given query parameters.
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
  Future<DiscussionMessage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DiscussionMessageTable>? where,
    int? offset,
    _is.OrderByBuilder<DiscussionMessageTable>? orderBy,
    _is.OrderByListBuilder<DiscussionMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DiscussionMessage>(
      where: where?.call(DiscussionMessage.t),
      orderBy: orderBy?.call(DiscussionMessage.t),
      orderByList: orderByList?.call(DiscussionMessage.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DiscussionMessage] by its [id] or null if no such row exists.
  Future<DiscussionMessage?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DiscussionMessage>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DiscussionMessage]s in the list and returns the inserted rows.
  ///
  /// The returned [DiscussionMessage]s will have their `id` fields set.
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
  Future<List<DiscussionMessage>> insert(
    _is.DatabaseSession session,
    List<DiscussionMessage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DiscussionMessage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DiscussionMessage] and returns the inserted row.
  ///
  /// The returned [DiscussionMessage] will have its `id` field set.
  Future<DiscussionMessage> insertRow(
    _is.DatabaseSession session,
    DiscussionMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DiscussionMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DiscussionMessage]s in the list and returns the resulting rows.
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
  /// The returned [DiscussionMessage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DiscussionMessage>> upsert(
    _is.DatabaseSession session,
    List<DiscussionMessage> rows, {
    required _is.ColumnSelections<DiscussionMessageTable> conflictColumns,
    _is.ColumnSelections<DiscussionMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<DiscussionMessageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DiscussionMessage>(
      rows,
      conflictColumns: conflictColumns(DiscussionMessage.t),
      updateColumns: updateColumns?.call(DiscussionMessage.t),
      updateWhere: updateWhere?.call(DiscussionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DiscussionMessage] and returns the resulting row.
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
  /// The returned [DiscussionMessage] will have its `id` field set.
  Future<DiscussionMessage?> upsertRow(
    _is.DatabaseSession session,
    DiscussionMessage row, {
    required _is.ColumnSelections<DiscussionMessageTable> conflictColumns,
    _is.ColumnSelections<DiscussionMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<DiscussionMessageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DiscussionMessage>(
      row,
      conflictColumns: conflictColumns(DiscussionMessage.t),
      updateColumns: updateColumns?.call(DiscussionMessage.t),
      updateWhere: updateWhere?.call(DiscussionMessage.t),
      transaction: transaction,
    );
  }

  /// Updates all [DiscussionMessage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DiscussionMessage>> update(
    _is.DatabaseSession session,
    List<DiscussionMessage> rows, {
    _is.ColumnSelections<DiscussionMessageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DiscussionMessage>(
      rows,
      columns: columns?.call(DiscussionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DiscussionMessage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DiscussionMessage> updateRow(
    _is.DatabaseSession session,
    DiscussionMessage row, {
    _is.ColumnSelections<DiscussionMessageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DiscussionMessage>(
      row,
      columns: columns?.call(DiscussionMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DiscussionMessage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DiscussionMessage?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DiscussionMessageUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DiscussionMessage>(
      id,
      columnValues: columnValues(DiscussionMessage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DiscussionMessage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DiscussionMessage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DiscussionMessageUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DiscussionMessageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DiscussionMessageTable>? orderBy,
    _is.OrderByListBuilder<DiscussionMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DiscussionMessage>(
      columnValues: columnValues(DiscussionMessage.t.updateTable),
      where: where(DiscussionMessage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DiscussionMessage.t),
      orderByList: orderByList?.call(DiscussionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DiscussionMessage]s in the list and returns the deleted rows.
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
  Future<List<DiscussionMessage>> delete(
    _is.DatabaseSession session,
    List<DiscussionMessage> rows, {
    _is.OrderByBuilder<DiscussionMessageTable>? orderBy,
    _is.OrderByListBuilder<DiscussionMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DiscussionMessage>(
      rows,
      orderBy: orderBy?.call(DiscussionMessage.t),
      orderByList: orderByList?.call(DiscussionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DiscussionMessage].
  Future<DiscussionMessage> deleteRow(
    _is.DatabaseSession session,
    DiscussionMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DiscussionMessage>(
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
  Future<List<DiscussionMessage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DiscussionMessageTable> where,
    _is.OrderByBuilder<DiscussionMessageTable>? orderBy,
    _is.OrderByListBuilder<DiscussionMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DiscussionMessage>(
      where: where(DiscussionMessage.t),
      orderBy: orderBy?.call(DiscussionMessage.t),
      orderByList: orderByList?.call(DiscussionMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DiscussionMessageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DiscussionMessage>(
      where: where?.call(DiscussionMessage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DiscussionMessage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DiscussionMessageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DiscussionMessage>(
      where: where(DiscussionMessage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
