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

abstract class OrganizationInvitation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue invitedByUserId,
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
      invitedByUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['invitedByUserId'],
      ),
      status: jsonSerialization['status'] as String?,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int organizationId;

  int? departmentId;

  String email;

  _i6e9dcvd.OrgRole role;

  String inviteCode;

  _isc.UuidValue invitedByUserId;

  String status;

  DateTime expiresAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [OrganizationInvitation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrganizationInvitation copyWith({
    int? id,
    int? organizationId,
    int? departmentId,
    String? email,
    _i6e9dcvd.OrgRole? role,
    String? inviteCode,
    _isc.UuidValue? invitedByUserId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
    required _isc.UuidValue invitedByUserId,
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
  @_isc.useResult
  @override
  OrganizationInvitation copyWith({
    Object? id = _Undefined,
    int? organizationId,
    Object? departmentId = _Undefined,
    String? email,
    _i6e9dcvd.OrgRole? role,
    String? inviteCode,
    _isc.UuidValue? invitedByUserId,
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
