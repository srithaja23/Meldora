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
import 'enums.dart' as _i6e9dcvd;

abstract class RoomParticipant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomParticipant._({
    this.id,
    required this.roomId,
    required this.authUserId,
    required this.displayName,
    required this.email,
    _i6e9dcvd.OrgRole? role,
    bool? isHost,
    bool? isOnline,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) : role = role ?? _i6e9dcvd.OrgRole.employee,
       isHost = isHost ?? false,
       isOnline = isOnline ?? true,
       joinedAt = joinedAt ?? DateTime.now(),
       lastSeenAt = lastSeenAt ?? DateTime.now();

  factory RoomParticipant({
    int? id,
    required int roomId,
    required _isc.UuidValue authUserId,
    required String displayName,
    required String email,
    _i6e9dcvd.OrgRole? role,
    bool? isHost,
    bool? isOnline,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) = _RoomParticipantImpl;

  factory RoomParticipant.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomParticipant(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      displayName: jsonSerialization['displayName'] as String,
      email: jsonSerialization['email'] as String,
      role: jsonSerialization['role'] == null
          ? null
          : _i6e9dcvd.OrgRole.fromJson((jsonSerialization['role'] as String)),
      isHost: jsonSerialization['isHost'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isHost']),
      isOnline: jsonSerialization['isOnline'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isOnline']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSeenAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  _isc.UuidValue authUserId;

  String displayName;

  String email;

  _i6e9dcvd.OrgRole role;

  bool isHost;

  bool isOnline;

  DateTime joinedAt;

  DateTime lastSeenAt;

  /// Returns a shallow copy of this [RoomParticipant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomParticipant copyWith({
    int? id,
    int? roomId,
    _isc.UuidValue? authUserId,
    String? displayName,
    String? email,
    _i6e9dcvd.OrgRole? role,
    bool? isHost,
    bool? isOnline,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomParticipant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      'email': email,
      'role': role.toJson(),
      'isHost': isHost,
      'isOnline': isOnline,
      'joinedAt': joinedAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomParticipant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      'email': email,
      'role': role.toJson(),
      'isHost': isHost,
      'isOnline': isOnline,
      'joinedAt': joinedAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomParticipantImpl extends RoomParticipant {
  _RoomParticipantImpl({
    int? id,
    required int roomId,
    required _isc.UuidValue authUserId,
    required String displayName,
    required String email,
    _i6e9dcvd.OrgRole? role,
    bool? isHost,
    bool? isOnline,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) : super._(
         id: id,
         roomId: roomId,
         authUserId: authUserId,
         displayName: displayName,
         email: email,
         role: role,
         isHost: isHost,
         isOnline: isOnline,
         joinedAt: joinedAt,
         lastSeenAt: lastSeenAt,
       );

  /// Returns a shallow copy of this [RoomParticipant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomParticipant copyWith({
    Object? id = _Undefined,
    int? roomId,
    _isc.UuidValue? authUserId,
    String? displayName,
    String? email,
    _i6e9dcvd.OrgRole? role,
    bool? isHost,
    bool? isOnline,
    DateTime? joinedAt,
    DateTime? lastSeenAt,
  }) {
    return RoomParticipant(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      authUserId: authUserId ?? this.authUserId,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      role: role ?? this.role,
      isHost: isHost ?? this.isHost,
      isOnline: isOnline ?? this.isOnline,
      joinedAt: joinedAt ?? this.joinedAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }
}
