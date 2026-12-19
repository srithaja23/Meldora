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

abstract class AuditLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditLog._({
    this.id,
    this.organizationId,
    this.roomId,
    this.actorUserId,
    required this.actorName,
    required this.action,
    required this.resourceType,
    this.resourceId,
    required this.details,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AuditLog({
    int? id,
    int? organizationId,
    int? roomId,
    _isc.UuidValue? actorUserId,
    required String actorName,
    required String action,
    required String resourceType,
    String? resourceId,
    required String details,
    DateTime? createdAt,
  }) = _AuditLogImpl;

  factory AuditLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditLog(
      id: jsonSerialization['id'] as int?,
      organizationId: jsonSerialization['organizationId'] as int?,
      roomId: jsonSerialization['roomId'] as int?,
      actorUserId: jsonSerialization['actorUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['actorUserId'],
            ),
      actorName: jsonSerialization['actorName'] as String,
      action: jsonSerialization['action'] as String,
      resourceType: jsonSerialization['resourceType'] as String,
      resourceId: jsonSerialization['resourceId'] as String?,
      details: jsonSerialization['details'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? organizationId;

  int? roomId;

  _isc.UuidValue? actorUserId;

  String actorName;

  String action;

  String resourceType;

  String? resourceId;

  String details;

  DateTime createdAt;

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditLog copyWith({
    int? id,
    int? organizationId,
    int? roomId,
    _isc.UuidValue? actorUserId = const _isc.$UndefinedUuidValue(),
    String? actorName,
    String? action,
    String? resourceType,
    String? resourceId,
    String? details,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditLog',
      if (id != null) 'id': id,
      if (organizationId != null) 'organizationId': organizationId,
      if (roomId != null) 'roomId': roomId,
      if (actorUserId != null) 'actorUserId': actorUserId?.toJson(),
      'actorName': actorName,
      'action': action,
      'resourceType': resourceType,
      if (resourceId != null) 'resourceId': resourceId,
      'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditLog',
      if (id != null) 'id': id,
      if (organizationId != null) 'organizationId': organizationId,
      if (roomId != null) 'roomId': roomId,
      if (actorUserId != null) 'actorUserId': actorUserId?.toJson(),
      'actorName': actorName,
      'action': action,
      'resourceType': resourceType,
      if (resourceId != null) 'resourceId': resourceId,
      'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditLogImpl extends AuditLog {
  _AuditLogImpl({
    int? id,
    int? organizationId,
    int? roomId,
    _isc.UuidValue? actorUserId,
    required String actorName,
    required String action,
    required String resourceType,
    String? resourceId,
    required String details,
    DateTime? createdAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         roomId: roomId,
         actorUserId: actorUserId,
         actorName: actorName,
         action: action,
         resourceType: resourceType,
         resourceId: resourceId,
         details: details,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditLog copyWith({
    Object? id = _Undefined,
    Object? organizationId = _Undefined,
    Object? roomId = _Undefined,
    _isc.UuidValue? actorUserId = const _isc.$UndefinedUuidValue(),
    String? actorName,
    String? action,
    String? resourceType,
    Object? resourceId = _Undefined,
    String? details,
    DateTime? createdAt,
  }) {
    return AuditLog(
      id: id is int? ? id : this.id,
      organizationId: organizationId is int?
          ? organizationId
          : this.organizationId,
      roomId: roomId is int? ? roomId : this.roomId,
      actorUserId: actorUserId is _isc.UndefinedSentinel
          ? this.actorUserId
          : actorUserId,
      actorName: actorName ?? this.actorName,
      action: action ?? this.action,
      resourceType: resourceType ?? this.resourceType,
      resourceId: resourceId is String? ? resourceId : this.resourceId,
      details: details ?? this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
