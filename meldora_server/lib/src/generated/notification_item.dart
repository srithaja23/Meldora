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
import 'notification_type.dart' as _igc0nsfd;

abstract class NotificationItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NotificationItem._({
    this.id,
    required this.recipientUserId,
    this.organizationId,
    this.roomId,
    required this.type,
    required this.title,
    required this.message,
    bool? isRead,
    DateTime? createdAt,
  }) : isRead = isRead ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory NotificationItem({
    int? id,
    required _is.UuidValue recipientUserId,
    int? organizationId,
    int? roomId,
    required _igc0nsfd.NotificationType type,
    required String title,
    required String message,
    bool? isRead,
    DateTime? createdAt,
  }) = _NotificationItemImpl;

  factory NotificationItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return NotificationItem(
      id: jsonSerialization['id'] as int?,
      recipientUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['recipientUserId'],
      ),
      organizationId: jsonSerialization['organizationId'] as int?,
      roomId: jsonSerialization['roomId'] as int?,
      type: _igc0nsfd.NotificationType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      message: jsonSerialization['message'] as String,
      isRead: jsonSerialization['isRead'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = NotificationItemTable();

  static const db = NotificationItemRepository._();

  @override
  int? id;

  _is.UuidValue recipientUserId;

  int? organizationId;

  int? roomId;

  _igc0nsfd.NotificationType type;

  String title;

  String message;

  bool isRead;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NotificationItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NotificationItem copyWith({
    int? id,
    _is.UuidValue? recipientUserId,
    int? organizationId,
    int? roomId,
    _igc0nsfd.NotificationType? type,
    String? title,
    String? message,
    bool? isRead,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationItem',
      if (id != null) 'id': id,
      'recipientUserId': recipientUserId.toJson(),
      if (organizationId != null) 'organizationId': organizationId,
      if (roomId != null) 'roomId': roomId,
      'type': type.toJson(),
      'title': title,
      'message': message,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationItem',
      if (id != null) 'id': id,
      'recipientUserId': recipientUserId.toJson(),
      if (organizationId != null) 'organizationId': organizationId,
      if (roomId != null) 'roomId': roomId,
      'type': type.toJson(),
      'title': title,
      'message': message,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  static NotificationItemInclude include() {
    return NotificationItemInclude._();
  }

  static NotificationItemIncludeList includeList({
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    NotificationItemInclude? include,
  }) {
    return NotificationItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationItemImpl extends NotificationItem {
  _NotificationItemImpl({
    int? id,
    required _is.UuidValue recipientUserId,
    int? organizationId,
    int? roomId,
    required _igc0nsfd.NotificationType type,
    required String title,
    required String message,
    bool? isRead,
    DateTime? createdAt,
  }) : super._(
         id: id,
         recipientUserId: recipientUserId,
         organizationId: organizationId,
         roomId: roomId,
         type: type,
         title: title,
         message: message,
         isRead: isRead,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [NotificationItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NotificationItem copyWith({
    Object? id = _Undefined,
    _is.UuidValue? recipientUserId,
    Object? organizationId = _Undefined,
    Object? roomId = _Undefined,
    _igc0nsfd.NotificationType? type,
    String? title,
    String? message,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return NotificationItem(
      id: id is int? ? id : this.id,
      recipientUserId: recipientUserId ?? this.recipientUserId,
      organizationId: organizationId is int?
          ? organizationId
          : this.organizationId,
      roomId: roomId is int? ? roomId : this.roomId,
      type: type ?? this.type,
      title: title ?? this.title,
      message: message ?? this.message,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class NotificationItemUpdateTable
    extends _is.UpdateTable<NotificationItemTable> {
  NotificationItemUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> recipientUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.recipientUserId,
    value,
  );

  _is.ColumnValue<int, int> organizationId(int? value) => _is.ColumnValue(
    table.organizationId,
    value,
  );

  _is.ColumnValue<int, int> roomId(int? value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<_igc0nsfd.NotificationType, _igc0nsfd.NotificationType> type(
    _igc0nsfd.NotificationType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> message(String value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<bool, bool> isRead(bool value) => _is.ColumnValue(
    table.isRead,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class NotificationItemTable extends _is.Table<int?> {
  NotificationItemTable({super.tableRelation})
    : super(tableName: 'notification_item') {
    updateTable = NotificationItemUpdateTable(this);
    recipientUserId = _is.ColumnUuid(
      'recipientUserId',
      this,
    );
    organizationId = _is.ColumnInt(
      'organizationId',
      this,
    );
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    isRead = _is.ColumnBool(
      'isRead',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final NotificationItemUpdateTable updateTable;

  late final _is.ColumnUuid recipientUserId;

  late final _is.ColumnInt organizationId;

  late final _is.ColumnInt roomId;

  late final _is.ColumnEnum<_igc0nsfd.NotificationType> type;

  late final _is.ColumnString title;

  late final _is.ColumnString message;

  late final _is.ColumnBool isRead;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    recipientUserId,
    organizationId,
    roomId,
    type,
    title,
    message,
    isRead,
    createdAt,
  ];
}

class NotificationItemInclude extends _is.IncludeObject {
  NotificationItemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NotificationItem.t;
}

class NotificationItemIncludeList extends _is.IncludeList {
  NotificationItemIncludeList._({
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NotificationItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NotificationItem.t;
}

class NotificationItemRepository {
  const NotificationItemRepository._();

  /// Returns a list of [NotificationItem]s matching the given query parameters.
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
  Future<List<NotificationItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NotificationItem>(
      where: where?.call(NotificationItem.t),
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NotificationItem]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NotificationItem.t`.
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
  _ida.Stream<List<NotificationItem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NotificationItem>(
      where: where?.call(NotificationItem.t),
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NotificationItem] matching the given query parameters.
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
  Future<NotificationItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NotificationItem>(
      where: where?.call(NotificationItem.t),
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NotificationItem] by its [id] or null if no such row exists.
  Future<NotificationItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NotificationItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NotificationItem]s in the list and returns the inserted rows.
  ///
  /// The returned [NotificationItem]s will have their `id` fields set.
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
  Future<List<NotificationItem>> insert(
    _is.DatabaseSession session,
    List<NotificationItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NotificationItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NotificationItem] and returns the inserted row.
  ///
  /// The returned [NotificationItem] will have its `id` field set.
  Future<NotificationItem> insertRow(
    _is.DatabaseSession session,
    NotificationItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NotificationItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NotificationItem]s in the list and returns the resulting rows.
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
  /// The returned [NotificationItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationItem>> upsert(
    _is.DatabaseSession session,
    List<NotificationItem> rows, {
    required _is.ColumnSelections<NotificationItemTable> conflictColumns,
    _is.ColumnSelections<NotificationItemTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NotificationItem>(
      rows,
      conflictColumns: conflictColumns(NotificationItem.t),
      updateColumns: updateColumns?.call(NotificationItem.t),
      updateWhere: updateWhere?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NotificationItem] and returns the resulting row.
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
  /// The returned [NotificationItem] will have its `id` field set.
  Future<NotificationItem?> upsertRow(
    _is.DatabaseSession session,
    NotificationItem row, {
    required _is.ColumnSelections<NotificationItemTable> conflictColumns,
    _is.ColumnSelections<NotificationItemTable>? updateColumns,
    _is.WhereExpressionBuilder<NotificationItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NotificationItem>(
      row,
      conflictColumns: conflictColumns(NotificationItem.t),
      updateColumns: updateColumns?.call(NotificationItem.t),
      updateWhere: updateWhere?.call(NotificationItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationItem>> update(
    _is.DatabaseSession session,
    List<NotificationItem> rows, {
    _is.ColumnSelections<NotificationItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NotificationItem>(
      rows,
      columns: columns?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NotificationItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NotificationItem> updateRow(
    _is.DatabaseSession session,
    NotificationItem row, {
    _is.ColumnSelections<NotificationItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NotificationItem>(
      row,
      columns: columns?.call(NotificationItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NotificationItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NotificationItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NotificationItemUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NotificationItem>(
      id,
      columnValues: columnValues(NotificationItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NotificationItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NotificationItemUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<NotificationItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NotificationItem>(
      columnValues: columnValues(NotificationItem.t.updateTable),
      where: where(NotificationItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NotificationItem]s in the list and returns the deleted rows.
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
  Future<List<NotificationItem>> delete(
    _is.DatabaseSession session,
    List<NotificationItem> rows, {
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NotificationItem>(
      rows,
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NotificationItem].
  Future<NotificationItem> deleteRow(
    _is.DatabaseSession session,
    NotificationItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NotificationItem>(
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
  Future<List<NotificationItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationItemTable> where,
    _is.OrderByBuilder<NotificationItemTable>? orderBy,
    _is.OrderByListBuilder<NotificationItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NotificationItem>(
      where: where(NotificationItem.t),
      orderBy: orderBy?.call(NotificationItem.t),
      orderByList: orderByList?.call(NotificationItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NotificationItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NotificationItem>(
      where: where?.call(NotificationItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NotificationItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NotificationItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NotificationItem>(
      where: where(NotificationItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
