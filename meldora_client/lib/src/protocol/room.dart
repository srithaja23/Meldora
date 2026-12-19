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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'room_category.dart' as _izluahdh;
import 'room_status.dart' as _ilj1at52;
import 'room_visibility.dart' as _ist6htdz;

abstract class Room
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue hostUserId,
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
      hostUserId: _isc.UuidValueJsonExtension.fromJson(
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
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['allowGuestJoin'],
            ),
      allowParticipantIdeas: jsonSerialization['allowParticipantIdeas'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['allowParticipantIdeas'],
            ),
      allowParticipantComments:
          jsonSerialization['allowParticipantComments'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['allowParticipantComments'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _ilj1at52.RoomStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
      activeMomentJson: jsonSerialization['activeMomentJson'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int organizationId;

  int? departmentId;

  String name;

  String description;

  _izluahdh.RoomCategory category;

  String roomCode;

  _isc.UuidValue hostUserId;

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

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Room copyWith({
    int? id,
    int? organizationId,
    int? departmentId,
    String? name,
    String? description,
    _izluahdh.RoomCategory? category,
    String? roomCode,
    _isc.UuidValue? hostUserId,
    String? hostName,
    int? capacity,
    _ist6htdz.RoomVisibility? visibility,
    bool? allowGuestJoin,
    bool? allowParticipantIdeas,
    bool? allowParticipantComments,
    _ilj1at52.RoomStatus? status,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
    required _isc.UuidValue hostUserId,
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
  @_isc.useResult
  @override
  Room copyWith({
    Object? id = _Undefined,
    int? organizationId,
    Object? departmentId = _Undefined,
    String? name,
    String? description,
    _izluahdh.RoomCategory? category,
    String? roomCode,
    _isc.UuidValue? hostUserId,
    String? hostName,
    int? capacity,
    _ist6htdz.RoomVisibility? visibility,
    bool? allowGuestJoin,
    bool? allowParticipantIdeas,
    bool? allowParticipantComments,
    _ilj1at52.RoomStatus? status,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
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
      expiresAt: expiresAt is _isc.UndefinedSentinel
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
