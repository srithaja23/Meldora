/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:meldora_server/src/generated/protocol.dart' as _iz129wlt;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'enums.dart' as _i6e9dcvd;

abstract class MeldoraProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MeldoraProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.displayName,
    required this.email,
    this.avatarUrl,
    this.activeOrganizationId,
    this.departmentId,
    String? designation,
    _i6e9dcvd.OrgRole? defaultRole,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : designation = designation ?? 'Member',
       defaultRole = defaultRole ?? _i6e9dcvd.OrgRole.employee,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory MeldoraProfile({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String displayName,
    required String email,
    String? avatarUrl,
    int? activeOrganizationId,
    int? departmentId,
    String? designation,
    _i6e9dcvd.OrgRole? defaultRole,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _MeldoraProfileImpl;

  factory MeldoraProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return MeldoraProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iz129wlt.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      displayName: jsonSerialization['displayName'] as String,
      email: jsonSerialization['email'] as String,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      activeOrganizationId: jsonSerialization['activeOrganizationId'] as int?,
      departmentId: jsonSerialization['departmentId'] as int?,
      designation: jsonSerialization['designation'] as String?,
      defaultRole: jsonSerialization['defaultRole'] == null
          ? null
          : _i6e9dcvd.OrgRole.fromJson(
              (jsonSerialization['defaultRole'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = MeldoraProfileTable();

  static const db = MeldoraProfileRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  String displayName;

  String email;

  String? avatarUrl;

  int? activeOrganizationId;

  int? departmentId;

  String designation;

  _i6e9dcvd.OrgRole defaultRole;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MeldoraProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MeldoraProfile copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedMeldoraProfile$authUser(),
    String? displayName,
    String? email,
    String? avatarUrl,
    int? activeOrganizationId,
    int? departmentId,
    String? designation,
    _i6e9dcvd.OrgRole? defaultRole,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MeldoraProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'displayName': displayName,
      'email': email,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (activeOrganizationId != null)
        'activeOrganizationId': activeOrganizationId,
      if (departmentId != null) 'departmentId': departmentId,
      'designation': designation,
      'defaultRole': defaultRole.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MeldoraProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'displayName': displayName,
      'email': email,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (activeOrganizationId != null)
        'activeOrganizationId': activeOrganizationId,
      if (departmentId != null) 'departmentId': departmentId,
      'designation': designation,
      'defaultRole': defaultRole.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static MeldoraProfileInclude include({_iacs.AuthUserInclude? authUser}) {
    return MeldoraProfileInclude._(authUser: authUser);
  }

  static MeldoraProfileIncludeList includeList({
    _is.WhereExpressionBuilder<MeldoraProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MeldoraProfileTable>? orderBy,
    _is.OrderByListBuilder<MeldoraProfileTable>? orderByList,
    MeldoraProfileInclude? include,
  }) {
    return MeldoraProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MeldoraProfile.t),
      orderByList: orderByList?.call(MeldoraProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedMeldoraProfile$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedMeldoraProfile$authUser();
}

class _MeldoraProfileImpl extends MeldoraProfile {
  _MeldoraProfileImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String displayName,
    required String email,
    String? avatarUrl,
    int? activeOrganizationId,
    int? departmentId,
    String? designation,
    _i6e9dcvd.OrgRole? defaultRole,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         displayName: displayName,
         email: email,
         avatarUrl: avatarUrl,
         activeOrganizationId: activeOrganizationId,
         departmentId: departmentId,
         designation: designation,
         defaultRole: defaultRole,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MeldoraProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MeldoraProfile copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedMeldoraProfile$authUser(),
    String? displayName,
    String? email,
    Object? avatarUrl = _Undefined,
    Object? activeOrganizationId = _Undefined,
    Object? departmentId = _Undefined,
    String? designation,
    _i6e9dcvd.OrgRole? defaultRole,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MeldoraProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      activeOrganizationId: activeOrganizationId is int?
          ? activeOrganizationId
          : this.activeOrganizationId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      designation: designation ?? this.designation,
      defaultRole: defaultRole ?? this.defaultRole,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class MeldoraProfileUpdateTable extends _is.UpdateTable<MeldoraProfileTable> {
  MeldoraProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> avatarUrl(String? value) => _is.ColumnValue(
    table.avatarUrl,
    value,
  );

  _is.ColumnValue<int, int> activeOrganizationId(int? value) => _is.ColumnValue(
    table.activeOrganizationId,
    value,
  );

  _is.ColumnValue<int, int> departmentId(int? value) => _is.ColumnValue(
    table.departmentId,
    value,
  );

  _is.ColumnValue<String, String> designation(String value) => _is.ColumnValue(
    table.designation,
    value,
  );

  _is.ColumnValue<_i6e9dcvd.OrgRole, _i6e9dcvd.OrgRole> defaultRole(
    _i6e9dcvd.OrgRole value,
  ) => _is.ColumnValue(
    table.defaultRole,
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

class MeldoraProfileTable extends _is.Table<int?> {
  MeldoraProfileTable({super.tableRelation})
    : super(tableName: 'meldora_profile') {
    updateTable = MeldoraProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    avatarUrl = _is.ColumnString(
      'avatarUrl',
      this,
    );
    activeOrganizationId = _is.ColumnInt(
      'activeOrganizationId',
      this,
    );
    departmentId = _is.ColumnInt(
      'departmentId',
      this,
    );
    designation = _is.ColumnString(
      'designation',
      this,
      hasDefault: true,
    );
    defaultRole = _is.ColumnEnum(
      'defaultRole',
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

  late final MeldoraProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString displayName;

  late final _is.ColumnString email;

  late final _is.ColumnString avatarUrl;

  late final _is.ColumnInt activeOrganizationId;

  late final _is.ColumnInt departmentId;

  late final _is.ColumnString designation;

  late final _is.ColumnEnum<_i6e9dcvd.OrgRole> defaultRole;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: MeldoraProfile.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    displayName,
    email,
    avatarUrl,
    activeOrganizationId,
    departmentId,
    designation,
    defaultRole,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class MeldoraProfileInclude extends _is.IncludeObject {
  MeldoraProfileInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => MeldoraProfile.t;
}

class MeldoraProfileIncludeList extends _is.IncludeList {
  MeldoraProfileIncludeList._({
    _is.WhereExpressionBuilder<MeldoraProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MeldoraProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MeldoraProfile.t;
}

class MeldoraProfileRepository {
  const MeldoraProfileRepository._();

  final attachRow = const MeldoraProfileAttachRowRepository._();

  /// Returns a list of [MeldoraProfile]s matching the given query parameters.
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
  Future<List<MeldoraProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MeldoraProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MeldoraProfileTable>? orderBy,
    _is.OrderByListBuilder<MeldoraProfileTable>? orderByList,
    _is.Transaction? transaction,
    MeldoraProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MeldoraProfile>(
      where: where?.call(MeldoraProfile.t),
      orderBy: orderBy?.call(MeldoraProfile.t),
      orderByList: orderByList?.call(MeldoraProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MeldoraProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MeldoraProfile.t`.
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
  _ida.Stream<List<MeldoraProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MeldoraProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MeldoraProfileTable>? orderBy,
    _is.OrderByListBuilder<MeldoraProfileTable>? orderByList,
    MeldoraProfileInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MeldoraProfile>(
      where: where?.call(MeldoraProfile.t),
      orderBy: orderBy?.call(MeldoraProfile.t),
      orderByList: orderByList?.call(MeldoraProfile.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MeldoraProfile] matching the given query parameters.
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
  Future<MeldoraProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MeldoraProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<MeldoraProfileTable>? orderBy,
    _is.OrderByListBuilder<MeldoraProfileTable>? orderByList,
    _is.Transaction? transaction,
    MeldoraProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MeldoraProfile>(
      where: where?.call(MeldoraProfile.t),
      orderBy: orderBy?.call(MeldoraProfile.t),
      orderByList: orderByList?.call(MeldoraProfile.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MeldoraProfile] by its [id] or null if no such row exists.
  Future<MeldoraProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    MeldoraProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MeldoraProfile>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MeldoraProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [MeldoraProfile]s will have their `id` fields set.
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
  Future<List<MeldoraProfile>> insert(
    _is.DatabaseSession session,
    List<MeldoraProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MeldoraProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MeldoraProfile] and returns the inserted row.
  ///
  /// The returned [MeldoraProfile] will have its `id` field set.
  Future<MeldoraProfile> insertRow(
    _is.DatabaseSession session,
    MeldoraProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MeldoraProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MeldoraProfile]s in the list and returns the resulting rows.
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
  /// The returned [MeldoraProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MeldoraProfile>> upsert(
    _is.DatabaseSession session,
    List<MeldoraProfile> rows, {
    required _is.ColumnSelections<MeldoraProfileTable> conflictColumns,
    _is.ColumnSelections<MeldoraProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<MeldoraProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MeldoraProfile>(
      rows,
      conflictColumns: conflictColumns(MeldoraProfile.t),
      updateColumns: updateColumns?.call(MeldoraProfile.t),
      updateWhere: updateWhere?.call(MeldoraProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MeldoraProfile] and returns the resulting row.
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
  /// The returned [MeldoraProfile] will have its `id` field set.
  Future<MeldoraProfile?> upsertRow(
    _is.DatabaseSession session,
    MeldoraProfile row, {
    required _is.ColumnSelections<MeldoraProfileTable> conflictColumns,
    _is.ColumnSelections<MeldoraProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<MeldoraProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MeldoraProfile>(
      row,
      conflictColumns: conflictColumns(MeldoraProfile.t),
      updateColumns: updateColumns?.call(MeldoraProfile.t),
      updateWhere: updateWhere?.call(MeldoraProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [MeldoraProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MeldoraProfile>> update(
    _is.DatabaseSession session,
    List<MeldoraProfile> rows, {
    _is.ColumnSelections<MeldoraProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MeldoraProfile>(
      rows,
      columns: columns?.call(MeldoraProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MeldoraProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MeldoraProfile> updateRow(
    _is.DatabaseSession session,
    MeldoraProfile row, {
    _is.ColumnSelections<MeldoraProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MeldoraProfile>(
      row,
      columns: columns?.call(MeldoraProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MeldoraProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MeldoraProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MeldoraProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MeldoraProfile>(
      id,
      columnValues: columnValues(MeldoraProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MeldoraProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MeldoraProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MeldoraProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MeldoraProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MeldoraProfileTable>? orderBy,
    _is.OrderByListBuilder<MeldoraProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MeldoraProfile>(
      columnValues: columnValues(MeldoraProfile.t.updateTable),
      where: where(MeldoraProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MeldoraProfile.t),
      orderByList: orderByList?.call(MeldoraProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MeldoraProfile]s in the list and returns the deleted rows.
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
  Future<List<MeldoraProfile>> delete(
    _is.DatabaseSession session,
    List<MeldoraProfile> rows, {
    _is.OrderByBuilder<MeldoraProfileTable>? orderBy,
    _is.OrderByListBuilder<MeldoraProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MeldoraProfile>(
      rows,
      orderBy: orderBy?.call(MeldoraProfile.t),
      orderByList: orderByList?.call(MeldoraProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MeldoraProfile].
  Future<MeldoraProfile> deleteRow(
    _is.DatabaseSession session,
    MeldoraProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MeldoraProfile>(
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
  Future<List<MeldoraProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MeldoraProfileTable> where,
    _is.OrderByBuilder<MeldoraProfileTable>? orderBy,
    _is.OrderByListBuilder<MeldoraProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MeldoraProfile>(
      where: where(MeldoraProfile.t),
      orderBy: orderBy?.call(MeldoraProfile.t),
      orderByList: orderByList?.call(MeldoraProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MeldoraProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MeldoraProfile>(
      where: where?.call(MeldoraProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MeldoraProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MeldoraProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MeldoraProfile>(
      where: where(MeldoraProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class MeldoraProfileAttachRowRepository {
  const MeldoraProfileAttachRowRepository._();

  /// Creates a relation between the given [MeldoraProfile] and [AuthUser]
  /// by setting the [MeldoraProfile]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    MeldoraProfile meldoraProfile,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (meldoraProfile.id == null) {
      throw ArgumentError.notNull('meldoraProfile.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $meldoraProfile = meldoraProfile.copyWith(authUserId: authUser.id);
    await session.db.updateRow<MeldoraProfile>(
      $meldoraProfile,
      columns: [MeldoraProfile.t.authUserId],
      transaction: transaction,
    );
  }
}
