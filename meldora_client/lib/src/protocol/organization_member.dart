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

abstract class OrganizationMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrganizationMember._({
    this.id,
    required this.organizationId,
    this.departmentId,
    required this.authUserId,
    required this.displayName,
    required this.email,
    String? designation,
    _i6e9dcvd.OrgRole? role,
    bool? isActive,
    DateTime? joinedAt,
  }) : designation = designation ?? 'Member',
       role = role ?? _i6e9dcvd.OrgRole.employee,
       isActive = isActive ?? true,
       joinedAt = joinedAt ?? DateTime.now();

  factory OrganizationMember({
    int? id,
    required int organizationId,
    int? departmentId,
    required _isc.UuidValue authUserId,
    required String displayName,
    required String email,
    String? designation,
    _i6e9dcvd.OrgRole? role,
    bool? isActive,
    DateTime? joinedAt,
  }) = _OrganizationMemberImpl;

  factory OrganizationMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrganizationMember(
      id: jsonSerialization['id'] as int?,
      organizationId: jsonSerialization['organizationId'] as int,
      departmentId: jsonSerialization['departmentId'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      displayName: jsonSerialization['displayName'] as String,
      email: jsonSerialization['email'] as String,
      designation: jsonSerialization['designation'] as String?,
      role: jsonSerialization['role'] == null
          ? null
          : _i6e9dcvd.OrgRole.fromJson((jsonSerialization['role'] as String)),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int organizationId;

  int? departmentId;

  _isc.UuidValue authUserId;

  String displayName;

  String email;

  String designation;

  _i6e9dcvd.OrgRole role;

  bool isActive;

  DateTime joinedAt;

  /// Returns a shallow copy of this [OrganizationMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrganizationMember copyWith({
    int? id,
    int? organizationId,
    int? departmentId,
    _isc.UuidValue? authUserId,
    String? displayName,
    String? email,
    String? designation,
    _i6e9dcvd.OrgRole? role,
    bool? isActive,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganizationMember',
      if (id != null) 'id': id,
      'organizationId': organizationId,
      if (departmentId != null) 'departmentId': departmentId,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      'email': email,
      'designation': designation,
      'role': role.toJson(),
      'isActive': isActive,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrganizationMember',
      if (id != null) 'id': id,
      'organizationId': organizationId,
      if (departmentId != null) 'departmentId': departmentId,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      'email': email,
      'designation': designation,
      'role': role.toJson(),
      'isActive': isActive,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrganizationMemberImpl extends OrganizationMember {
  _OrganizationMemberImpl({
    int? id,
    required int organizationId,
    int? departmentId,
    required _isc.UuidValue authUserId,
    required String displayName,
    required String email,
    String? designation,
    _i6e9dcvd.OrgRole? role,
    bool? isActive,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         organizationId: organizationId,
         departmentId: departmentId,
         authUserId: authUserId,
         displayName: displayName,
         email: email,
         designation: designation,
         role: role,
         isActive: isActive,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [OrganizationMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrganizationMember copyWith({
    Object? id = _Undefined,
    int? organizationId,
    Object? departmentId = _Undefined,
    _isc.UuidValue? authUserId,
    String? displayName,
    String? email,
    String? designation,
    _i6e9dcvd.OrgRole? role,
    bool? isActive,
    DateTime? joinedAt,
  }) {
    return OrganizationMember(
      id: id is int? ? id : this.id,
      organizationId: organizationId ?? this.organizationId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      authUserId: authUserId ?? this.authUserId,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      designation: designation ?? this.designation,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
