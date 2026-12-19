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
import 'room_category.dart' as _izluahdh;
import 'room_status.dart' as _ilj1at52;
import 'room_visibility.dart' as _ist6htdz;

abstract class Room implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Room._({
    this.id,
    required this.organizationId,
    this.departmentId,
    required this.name,
    required this.description,
    required this.category,
    required this.roomCode,
    required this.hostUserId,
    required this.hostName,
    int? capacity,
    _ist6htdz.RoomVisibility? visibility,
    bool? allowGuestJoin,
    bool? allowParticipantIdeas,
    bool? allowParticipantComments,
    _ilj1at52.RoomStatus? status,
    this.expiresAt,
    this.activeMomentJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : capacity = capacity ?? 50,
       visibility = visibility ?? _ist6htdz.RoomVisibility.organization,
       allowGuestJoin = allowGuestJoin ?? false,
       allowParticipantIdeas = allowParticipantIdeas ?? true,
       allowParticipantComments = allowParticipantComments ?? true,
       status = status ?? _ilj1at52.RoomStatus.active,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Room({
    int? id,
    required int organizationId,
    int? departmentId,
    required String name,
    required String description,
    required _izluahdh.RoomCategory category,
    required String roomCode,
    required _is.UuidValue hostUserId,
    required String hostName,
    int? capacity,
    _ist6htdz.RoomVisibility? visibility,
    bool? allowGuestJoin,
    bool? allowParticipantIdeas,
    bool? allowParticipantComments,
    _ilj1at52.RoomStatus? status,
    DateTime? expiresAt,
    String? activeMomentJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RoomImpl;

  factory Room.fromJson(Map<String, dynamic> jsonSerialization) {
    return Room(
      id: jsonSerialization['id'] as int?,
      organizationId: jsonSerialization['organizationId'] as int,
      departmentId: jsonSerialization['departmentId'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      category: _izluahdh.RoomCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      roomCode: jsonSerialization['roomCode'] as String,
      hostUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['hostUserId'],
      ),
      hostName: jsonSerialization['hostName'] as String,
      capacity: jsonSerialization['capacity'] as int?,
      visibility: jsonSerialization['visibility'] == null
          ? null
          : _ist6htdz.RoomVisibility.fromJson(
              (jsonSerialization['visibility'] as String),
            ),
      allowGuestJoin: jsonSerialization['allowGuestJoin'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['allowGuestJoin']),
      allowParticipantIdeas: jsonSerialization['allowParticipantIdeas'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['allowParticipantIdeas'],
            ),
      allowParticipantComments:
          jsonSerialization['allowParticipantComments'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['allowParticipantComments'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _ilj1at52.RoomStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
      activeMomentJson: jsonSerialization['activeMomentJson'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = RoomTable();

  static const db = RoomRepository._();

  @override
  int? id;

  int organizationId;

  int? departmentId;

  String name;

  String description;

  _izluahdh.RoomCategory category;

  String roomCode;

  _is.UuidValue hostUserId;

  String hostName;

  int capacity;

  _ist6htdz.RoomVisibility visibility;

  bool allowGuestJoin;

  bool allowParticipantIdeas;

  bool allowParticipantComments;

  _ilj1at52.RoomStatus status;

  DateTime? expiresAt;

  String? activeMomentJson;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Room copyWith({
    int? id,
    int? organizationId,
    int? departmentId,
    String? name,
    String? description,
    _izluahdh.RoomCategory? category,
    String? roomCode,
    _is.UuidValue? hostUserId,
    String? hostName,
    int? capacity,
    _ist6htdz.RoomVisibility? visibility,
    bool? allowGuestJoin,
    bool? allowParticipantIdeas,
    bool? allowParticipantComments,
    _ilj1at52.RoomStatus? status,
    DateTime? expiresAt = const _is.$UndefinedDateTime(),
    String? activeMomentJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'organizationId': organizationId,
      if (departmentId != null) 'departmentId': departmentId,
      'name': name,
      'description': description,
      'category': category.toJson(),
      'roomCode': roomCode,
      'hostUserId': hostUserId.toJson(),
      'hostName': hostName,
      'capacity': capacity,
      'visibility': visibility.toJson(),
      'allowGuestJoin': allowGuestJoin,
      'allowParticipantIdeas': allowParticipantIdeas,
      'allowParticipantComments': allowParticipantComments,
      'status': status.toJson(),
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      if (activeMomentJson != null) 'activeMomentJson': activeMomentJson,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'organizationId': organizationId,
      if (departmentId != null) 'departmentId': departmentId,
      'name': name,
      'description': description,
      'category': category.toJson(),
      'roomCode': roomCode,
      'hostUserId': hostUserId.toJson(),
      'hostName': hostName,
      'capacity': capacity,
      'visibility': visibility.toJson(),
      'allowGuestJoin': allowGuestJoin,
      'allowParticipantIdeas': allowParticipantIdeas,
      'allowParticipantComments': allowParticipantComments,
      'status': status.toJson(),
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      if (activeMomentJson != null) 'activeMomentJson': activeMomentJson,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RoomInclude include() {
    return RoomInclude._();
  }

  static RoomIncludeList includeList({
    _is.WhereExpressionBuilder<RoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomTable>? orderBy,
    _is.OrderByListBuilder<RoomTable>? orderByList,
    RoomInclude? include,
  }) {
    return RoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomImpl extends Room {
  _RoomImpl({
    int? id,
    required int organizationId,
    int? departmentId,
    required String name,
    required String description,
    required _izluahdh.RoomCategory category,
    required String roomCode,
    required _is.UuidValue hostUserId,
    required String hostName,
    int? capacity,
    _ist6htdz.RoomVisibility? visibility,
    bool? allowGuestJoin,
    bool? allowParticipantIdeas,
    bool? allowParticipantComments,
    _ilj1at52.RoomStatus? status,
    DateTime? expiresAt,
    String? activeMomentJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         departmentId: departmentId,
         name: name,
         description: description,
         category: category,
         roomCode: roomCode,
         hostUserId: hostUserId,
         hostName: hostName,
         capacity: capacity,
         visibility: visibility,
         allowGuestJoin: allowGuestJoin,
         allowParticipantIdeas: allowParticipantIdeas,
         allowParticipantComments: allowParticipantComments,
         status: status,
         expiresAt: expiresAt,
         activeMomentJson: activeMomentJson,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Room copyWith({
    Object? id = _Undefined,
    int? organizationId,
    Object? departmentId = _Undefined,
    String? name,
    String? description,
    _izluahdh.RoomCategory? category,
    String? roomCode,
    _is.UuidValue? hostUserId,
    String? hostName,
    int? capacity,
    _ist6htdz.RoomVisibility? visibility,
    bool? allowGuestJoin,
    bool? allowParticipantIdeas,
    bool? allowParticipantComments,
    _ilj1at52.RoomStatus? status,
    DateTime? expiresAt = const _is.$UndefinedDateTime(),
    Object? activeMomentJson = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Room(
      id: id is int? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      roomCode: roomCode ?? this.roomCode,
      hostUserId: hostUserId ?? this.hostUserId,
      hostName: hostName ?? this.hostName,
      capacity: capacity ?? this.capacity,
      visibility: visibility ?? this.visibility,
      allowGuestJoin: allowGuestJoin ?? this.allowGuestJoin,
      allowParticipantIdeas:
          allowParticipantIdeas ?? this.allowParticipantIdeas,
      allowParticipantComments:
          allowParticipantComments ?? this.allowParticipantComments,
      status: status ?? this.status,
      expiresAt: expiresAt is _is.UndefinedSentinel
          ? this.expiresAt
          : expiresAt,
      activeMomentJson: activeMomentJson is String?
          ? activeMomentJson
          : this.activeMomentJson,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RoomUpdateTable extends _is.UpdateTable<RoomTable> {
  RoomUpdateTable(super.table);

  _is.ColumnValue<int, int> organizationId(int value) => _is.ColumnValue(
    table.organizationId,
    value,
  );

  _is.ColumnValue<int, int> departmentId(int? value) => _is.ColumnValue(
    table.departmentId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_izluahdh.RoomCategory, _izluahdh.RoomCategory> category(
    _izluahdh.RoomCategory value,
  ) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> roomCode(String value) => _is.ColumnValue(
    table.roomCode,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> hostUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.hostUserId,
    value,
  );

  _is.ColumnValue<String, String> hostName(String value) => _is.ColumnValue(
    table.hostName,
    value,
  );

  _is.ColumnValue<int, int> capacity(int value) => _is.ColumnValue(
    table.capacity,
    value,
  );

  _is.ColumnValue<_ist6htdz.RoomVisibility, _ist6htdz.RoomVisibility>
  visibility(_ist6htdz.RoomVisibility value) => _is.ColumnValue(
    table.visibility,
    value,
  );

  _is.ColumnValue<bool, bool> allowGuestJoin(bool value) => _is.ColumnValue(
    table.allowGuestJoin,
    value,
  );

  _is.ColumnValue<bool, bool> allowParticipantIdeas(bool value) =>
      _is.ColumnValue(
        table.allowParticipantIdeas,
        value,
      );

  _is.ColumnValue<bool, bool> allowParticipantComments(bool value) =>
      _is.ColumnValue(
        table.allowParticipantComments,
        value,
      );

  _is.ColumnValue<_ilj1at52.RoomStatus, _ilj1at52.RoomStatus> status(
    _ilj1at52.RoomStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime? value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<String, String> activeMomentJson(String? value) =>
      _is.ColumnValue(
        table.activeMomentJson,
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

class RoomTable extends _is.Table<int?> {
  RoomTable({super.tableRelation}) : super(tableName: 'room') {
    updateTable = RoomUpdateTable(this);
    organizationId = _is.ColumnInt(
      'organizationId',
      this,
    );
    departmentId = _is.ColumnInt(
      'departmentId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    roomCode = _is.ColumnString(
      'roomCode',
      this,
    );
    hostUserId = _is.ColumnUuid(
      'hostUserId',
      this,
    );
    hostName = _is.ColumnString(
      'hostName',
      this,
    );
    capacity = _is.ColumnInt(
      'capacity',
      this,
      hasDefault: true,
    );
    visibility = _is.ColumnEnum(
      'visibility',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    allowGuestJoin = _is.ColumnBool(
      'allowGuestJoin',
      this,
      hasDefault: true,
    );
    allowParticipantIdeas = _is.ColumnBool(
      'allowParticipantIdeas',
      this,
      hasDefault: true,
    );
    allowParticipantComments = _is.ColumnBool(
      'allowParticipantComments',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    activeMomentJson = _is.ColumnString(
      'activeMomentJson',
      this,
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

  late final RoomUpdateTable updateTable;

  late final _is.ColumnInt organizationId;

  late final _is.ColumnInt departmentId;

  late final _is.ColumnString name;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_izluahdh.RoomCategory> category;

  late final _is.ColumnString roomCode;

  late final _is.ColumnUuid hostUserId;

  late final _is.ColumnString hostName;

  late final _is.ColumnInt capacity;

  late final _is.ColumnEnum<_ist6htdz.RoomVisibility> visibility;

  late final _is.ColumnBool allowGuestJoin;

  late final _is.ColumnBool allowParticipantIdeas;

  late final _is.ColumnBool allowParticipantComments;

  late final _is.ColumnEnum<_ilj1at52.RoomStatus> status;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnString activeMomentJson;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationId,
    departmentId,
    name,
    description,
    category,
    roomCode,
    hostUserId,
    hostName,
    capacity,
    visibility,
    allowGuestJoin,
    allowParticipantIdeas,
    allowParticipantComments,
    status,
    expiresAt,
    activeMomentJson,
    createdAt,
    updatedAt,
  ];
}

class RoomInclude extends _is.IncludeObject {
  RoomInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Room.t;
}

class RoomIncludeList extends _is.IncludeList {
  RoomIncludeList._({
    _is.WhereExpressionBuilder<RoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Room.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Room.t;
}

class RoomRepository {
  const RoomRepository._();

  /// Returns a list of [Room]s matching the given query parameters.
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
  Future<List<Room>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomTable>? orderBy,
    _is.OrderByListBuilder<RoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Room>(
      where: where?.call(Room.t),
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Room]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Room.t`.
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
  _ida.Stream<List<Room>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomTable>? orderBy,
    _is.OrderByListBuilder<RoomTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Room>(
      where: where?.call(Room.t),
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Room] matching the given query parameters.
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
  Future<Room?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomTable>? where,
    int? offset,
    _is.OrderByBuilder<RoomTable>? orderBy,
    _is.OrderByListBuilder<RoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Room>(
      where: where?.call(Room.t),
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Room] by its [id] or null if no such row exists.
  Future<Room?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Room>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Room]s in the list and returns the inserted rows.
  ///
  /// The returned [Room]s will have their `id` fields set.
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
  Future<List<Room>> insert(
    _is.DatabaseSession session,
    List<Room> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Room>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Room] and returns the inserted row.
  ///
  /// The returned [Room] will have its `id` field set.
  Future<Room> insertRow(
    _is.DatabaseSession session,
    Room row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Room>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Room]s in the list and returns the resulting rows.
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
  /// The returned [Room]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Room>> upsert(
    _is.DatabaseSession session,
    List<Room> rows, {
    required _is.ColumnSelections<RoomTable> conflictColumns,
    _is.ColumnSelections<RoomTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Room>(
      rows,
      conflictColumns: conflictColumns(Room.t),
      updateColumns: updateColumns?.call(Room.t),
      updateWhere: updateWhere?.call(Room.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Room] and returns the resulting row.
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
  /// The returned [Room] will have its `id` field set.
  Future<Room?> upsertRow(
    _is.DatabaseSession session,
    Room row, {
    required _is.ColumnSelections<RoomTable> conflictColumns,
    _is.ColumnSelections<RoomTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Room>(
      row,
      conflictColumns: conflictColumns(Room.t),
      updateColumns: updateColumns?.call(Room.t),
      updateWhere: updateWhere?.call(Room.t),
      transaction: transaction,
    );
  }

  /// Updates all [Room]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Room>> update(
    _is.DatabaseSession session,
    List<Room> rows, {
    _is.ColumnSelections<RoomTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Room>(
      rows,
      columns: columns?.call(Room.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Room]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Room> updateRow(
    _is.DatabaseSession session,
    Room row, {
    _is.ColumnSelections<RoomTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Room>(
      row,
      columns: columns?.call(Room.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Room] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Room?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoomUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Room>(
      id,
      columnValues: columnValues(Room.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Room]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Room>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoomUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RoomTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomTable>? orderBy,
    _is.OrderByListBuilder<RoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Room>(
      columnValues: columnValues(Room.t.updateTable),
      where: where(Room.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Room]s in the list and returns the deleted rows.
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
  Future<List<Room>> delete(
    _is.DatabaseSession session,
    List<Room> rows, {
    _is.OrderByBuilder<RoomTable>? orderBy,
    _is.OrderByListBuilder<RoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Room>(
      rows,
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Room].
  Future<Room> deleteRow(
    _is.DatabaseSession session,
    Room row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Room>(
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
  Future<List<Room>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomTable> where,
    _is.OrderByBuilder<RoomTable>? orderBy,
    _is.OrderByListBuilder<RoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Room>(
      where: where(Room.t),
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Room>(
      where: where?.call(Room.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Room] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Room>(
      where: where(Room.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
