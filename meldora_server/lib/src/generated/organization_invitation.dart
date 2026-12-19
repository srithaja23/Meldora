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
import 'enums.dart' as _i6e9dcvd;

abstract class OrganizationInvitation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  OrganizationInvitation._({
    this.id,
    required this.organizationId,
    this.departmentId,
    required this.email,
    _i6e9dcvd.OrgRole? role,
    required this.inviteCode,
    required this.invitedByUserId,
    String? status,
    required this.expiresAt,
    DateTime? createdAt,
  }) : role = role ?? _i6e9dcvd.OrgRole.employee,
       status = status ?? 'pending',
       createdAt = createdAt ?? DateTime.now();

  factory OrganizationInvitation({
    int? id,
    required int organizationId,
    int? departmentId,
    required String email,
    _i6e9dcvd.OrgRole? role,
    required String inviteCode,
    required _is.UuidValue invitedByUserId,
    String? status,
    required DateTime expiresAt,
    DateTime? createdAt,
  }) = _OrganizationInvitationImpl;

  factory OrganizationInvitation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OrganizationInvitation(
      id: jsonSerialization['id'] as int?,
      organizationId: jsonSerialization['organizationId'] as int,
      departmentId: jsonSerialization['departmentId'] as int?,
      email: jsonSerialization['email'] as String,
      role: jsonSerialization['role'] == null
          ? null
          : _i6e9dcvd.OrgRole.fromJson((jsonSerialization['role'] as String)),
      inviteCode: jsonSerialization['inviteCode'] as String,
      invitedByUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['invitedByUserId'],
      ),
      status: jsonSerialization['status'] as String?,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = OrganizationInvitationTable();

  static const db = OrganizationInvitationRepository._();

  @override
  int? id;

  int organizationId;

  int? departmentId;

  String email;

  _i6e9dcvd.OrgRole role;

  String inviteCode;

  _is.UuidValue invitedByUserId;

  String status;

  DateTime expiresAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OrganizationInvitation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OrganizationInvitation copyWith({
    int? id,
    int? organizationId,
    int? departmentId,
    String? email,
    _i6e9dcvd.OrgRole? role,
    String? inviteCode,
    _is.UuidValue? invitedByUserId,
    String? status,
    DateTime? expiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganizationInvitation',
      if (id != null) 'id': id,
      'organizationId': organizationId,
      if (departmentId != null) 'departmentId': departmentId,
      'email': email,
      'role': role.toJson(),
      'inviteCode': inviteCode,
      'invitedByUserId': invitedByUserId.toJson(),
      'status': status,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrganizationInvitation',
      if (id != null) 'id': id,
      'organizationId': organizationId,
      if (departmentId != null) 'departmentId': departmentId,
      'email': email,
      'role': role.toJson(),
      'inviteCode': inviteCode,
      'invitedByUserId': invitedByUserId.toJson(),
      'status': status,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static OrganizationInvitationInclude include() {
    return OrganizationInvitationInclude._();
  }

  static OrganizationInvitationIncludeList includeList({
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    OrganizationInvitationInclude? include,
  }) {
    return OrganizationInvitationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrganizationInvitationImpl extends OrganizationInvitation {
  _OrganizationInvitationImpl({
    int? id,
    required int organizationId,
    int? departmentId,
    required String email,
    _i6e9dcvd.OrgRole? role,
    required String inviteCode,
    required _is.UuidValue invitedByUserId,
    String? status,
    required DateTime expiresAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         departmentId: departmentId,
         email: email,
         role: role,
         inviteCode: inviteCode,
         invitedByUserId: invitedByUserId,
         status: status,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OrganizationInvitation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OrganizationInvitation copyWith({
    Object? id = _Undefined,
    int? organizationId,
    Object? departmentId = _Undefined,
    String? email,
    _i6e9dcvd.OrgRole? role,
    String? inviteCode,
    _is.UuidValue? invitedByUserId,
    String? status,
    DateTime? expiresAt,
    DateTime? createdAt,
  }) {
    return OrganizationInvitation(
      id: id is int? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      email: email ?? this.email,
      role: role ?? this.role,
      inviteCode: inviteCode ?? this.inviteCode,
      invitedByUserId: invitedByUserId ?? this.invitedByUserId,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class OrganizationInvitationUpdateTable
    extends _is.UpdateTable<OrganizationInvitationTable> {
  OrganizationInvitationUpdateTable(super.table);

  _is.ColumnValue<int, int> organizationId(int value) => _is.ColumnValue(
    table.organizationId,
    value,
  );

  _is.ColumnValue<int, int> departmentId(int? value) => _is.ColumnValue(
    table.departmentId,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<_i6e9dcvd.OrgRole, _i6e9dcvd.OrgRole> role(
    _i6e9dcvd.OrgRole value,
  ) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> inviteCode(String value) => _is.ColumnValue(
    table.inviteCode,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> invitedByUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.invitedByUserId,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class OrganizationInvitationTable extends _is.Table<int?> {
  OrganizationInvitationTable({super.tableRelation})
    : super(tableName: 'organization_invitation') {
    updateTable = OrganizationInvitationUpdateTable(this);
    organizationId = _is.ColumnInt(
      'organizationId',
      this,
    );
    departmentId = _is.ColumnInt(
      'departmentId',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    inviteCode = _is.ColumnString(
      'inviteCode',
      this,
    );
    invitedByUserId = _is.ColumnUuid(
      'invitedByUserId',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final OrganizationInvitationUpdateTable updateTable;

  late final _is.ColumnInt organizationId;

  late final _is.ColumnInt departmentId;

  late final _is.ColumnString email;

  late final _is.ColumnEnum<_i6e9dcvd.OrgRole> role;

  late final _is.ColumnString inviteCode;

  late final _is.ColumnUuid invitedByUserId;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    departmentId,
    email,
    role,
    inviteCode,
    invitedByUserId,
    status,
    expiresAt,
    createdAt,
  ];
}

class OrganizationInvitationInclude extends _is.IncludeObject {
  OrganizationInvitationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => OrganizationInvitation.t;
}

class OrganizationInvitationIncludeList extends _is.IncludeList {
  OrganizationInvitationIncludeList._({
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OrganizationInvitation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OrganizationInvitation.t;
}

class OrganizationInvitationRepository {
  const OrganizationInvitationRepository._();

  /// Returns a list of [OrganizationInvitation]s matching the given query parameters.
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
  Future<List<OrganizationInvitation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OrganizationInvitation>(
      where: where?.call(OrganizationInvitation.t),
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OrganizationInvitation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `OrganizationInvitation.t`.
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
  _ida.Stream<List<OrganizationInvitation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OrganizationInvitation>(
      where: where?.call(OrganizationInvitation.t),
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OrganizationInvitation] matching the given query parameters.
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
  Future<OrganizationInvitation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    int? offset,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OrganizationInvitation>(
      where: where?.call(OrganizationInvitation.t),
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OrganizationInvitation] by its [id] or null if no such row exists.
  Future<OrganizationInvitation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OrganizationInvitation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OrganizationInvitation]s in the list and returns the inserted rows.
  ///
  /// The returned [OrganizationInvitation]s will have their `id` fields set.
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
  Future<List<OrganizationInvitation>> insert(
    _is.DatabaseSession session,
    List<OrganizationInvitation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OrganizationInvitation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OrganizationInvitation] and returns the inserted row.
  ///
  /// The returned [OrganizationInvitation] will have its `id` field set.
  Future<OrganizationInvitation> insertRow(
    _is.DatabaseSession session,
    OrganizationInvitation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OrganizationInvitation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OrganizationInvitation]s in the list and returns the resulting rows.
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
  /// The returned [OrganizationInvitation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationInvitation>> upsert(
    _is.DatabaseSession session,
    List<OrganizationInvitation> rows, {
    required _is.ColumnSelections<OrganizationInvitationTable> conflictColumns,
    _is.ColumnSelections<OrganizationInvitationTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OrganizationInvitation>(
      rows,
      conflictColumns: conflictColumns(OrganizationInvitation.t),
      updateColumns: updateColumns?.call(OrganizationInvitation.t),
      updateWhere: updateWhere?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OrganizationInvitation] and returns the resulting row.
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
  /// The returned [OrganizationInvitation] will have its `id` field set.
  Future<OrganizationInvitation?> upsertRow(
    _is.DatabaseSession session,
    OrganizationInvitation row, {
    required _is.ColumnSelections<OrganizationInvitationTable> conflictColumns,
    _is.ColumnSelections<OrganizationInvitationTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OrganizationInvitation>(
      row,
      conflictColumns: conflictColumns(OrganizationInvitation.t),
      updateColumns: updateColumns?.call(OrganizationInvitation.t),
      updateWhere: updateWhere?.call(OrganizationInvitation.t),
      transaction: transaction,
    );
  }

  /// Updates all [OrganizationInvitation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationInvitation>> update(
    _is.DatabaseSession session,
    List<OrganizationInvitation> rows, {
    _is.ColumnSelections<OrganizationInvitationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OrganizationInvitation>(
      rows,
      columns: columns?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OrganizationInvitation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OrganizationInvitation> updateRow(
    _is.DatabaseSession session,
    OrganizationInvitation row, {
    _is.ColumnSelections<OrganizationInvitationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OrganizationInvitation>(
      row,
      columns: columns?.call(OrganizationInvitation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OrganizationInvitation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OrganizationInvitation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OrganizationInvitationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OrganizationInvitation>(
      id,
      columnValues: columnValues(OrganizationInvitation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OrganizationInvitation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganizationInvitation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrganizationInvitationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OrganizationInvitationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OrganizationInvitation>(
      columnValues: columnValues(OrganizationInvitation.t.updateTable),
      where: where(OrganizationInvitation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OrganizationInvitation]s in the list and returns the deleted rows.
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
  Future<List<OrganizationInvitation>> delete(
    _is.DatabaseSession session,
    List<OrganizationInvitation> rows, {
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OrganizationInvitation>(
      rows,
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OrganizationInvitation].
  Future<OrganizationInvitation> deleteRow(
    _is.DatabaseSession session,
    OrganizationInvitation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OrganizationInvitation>(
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
  Future<List<OrganizationInvitation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganizationInvitationTable> where,
    _is.OrderByBuilder<OrganizationInvitationTable>? orderBy,
    _is.OrderByListBuilder<OrganizationInvitationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OrganizationInvitation>(
      where: where(OrganizationInvitation.t),
      orderBy: orderBy?.call(OrganizationInvitation.t),
      orderByList: orderByList?.call(OrganizationInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganizationInvitationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OrganizationInvitation>(
      where: where?.call(OrganizationInvitation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OrganizationInvitation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganizationInvitationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OrganizationInvitation>(
      where: where(OrganizationInvitation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
