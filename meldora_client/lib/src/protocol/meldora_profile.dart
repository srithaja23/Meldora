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
import 'package:meldora_client/src/protocol/protocol.dart' as _i473bl17;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'enums.dart' as _i6e9dcvd;

abstract class MeldoraProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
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
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i473bl17.Protocol().deserialize<_iacc.AuthUser>(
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

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  String displayName;

  String email;

  String? avatarUrl;

  int? activeOrganizationId;

  int? departmentId;

  String designation;

  _i6e9dcvd.OrgRole defaultRole;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [MeldoraProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MeldoraProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedMeldoraProfile$authUser(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedMeldoraProfile$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedMeldoraProfile$authUser();
}

class _MeldoraProfileImpl extends MeldoraProfile {
  _MeldoraProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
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
  @_isc.useResult
  @override
  MeldoraProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedMeldoraProfile$authUser(),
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
      authUser: authUser is _isc.UndefinedSentinel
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
