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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'department.dart' as _i30690kx;
import 'enums.dart' as _i6e9dcvd;
import 'organization.dart' as _irjtvpke;
import 'organization_invitation.dart' as _i6br66rl;
import 'organization_member.dart' as _ium4dl39;

abstract class OrganizationOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrganizationOverview._({
    required this.organization,
    required this.departments,
    required this.members,
    required this.invitations,
    required this.myRole,
    required this.roomCount,
    required this.activeTaskCount,
  });

  factory OrganizationOverview({
    required _irjtvpke.Organization organization,
    required List<_i30690kx.Department> departments,
    required List<_ium4dl39.OrganizationMember> members,
    required List<_i6br66rl.OrganizationInvitation> invitations,
    required _i6e9dcvd.OrgRole myRole,
    required int roomCount,
    required int activeTaskCount,
  }) = _OrganizationOverviewImpl;

  factory OrganizationOverview.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OrganizationOverview(
      organization: _i473bl17.Protocol().deserialize<_irjtvpke.Organization>(
        jsonSerialization['organization'],
      ),
      departments: _i473bl17.Protocol().deserialize<List<_i30690kx.Department>>(
        jsonSerialization['departments'],
      ),
      members: _i473bl17.Protocol()
          .deserialize<List<_ium4dl39.OrganizationMember>>(
            jsonSerialization['members'],
          ),
      invitations: _i473bl17.Protocol()
          .deserialize<List<_i6br66rl.OrganizationInvitation>>(
            jsonSerialization['invitations'],
          ),
      myRole: _i6e9dcvd.OrgRole.fromJson(
        (jsonSerialization['myRole'] as String),
      ),
      roomCount: jsonSerialization['roomCount'] as int,
      activeTaskCount: jsonSerialization['activeTaskCount'] as int,
    );
  }

  _irjtvpke.Organization organization;

  List<_i30690kx.Department> departments;

  List<_ium4dl39.OrganizationMember> members;

  List<_i6br66rl.OrganizationInvitation> invitations;

  _i6e9dcvd.OrgRole myRole;

  int roomCount;

  int activeTaskCount;

  /// Returns a shallow copy of this [OrganizationOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrganizationOverview copyWith({
    _irjtvpke.Organization? organization,
    List<_i30690kx.Department>? departments,
    List<_ium4dl39.OrganizationMember>? members,
    List<_i6br66rl.OrganizationInvitation>? invitations,
    _i6e9dcvd.OrgRole? myRole,
    int? roomCount,
    int? activeTaskCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganizationOverview',
      'organization': organization.toJson(),
      'departments': departments.toJson(valueToJson: (v) => v.toJson()),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
      'invitations': invitations.toJson(valueToJson: (v) => v.toJson()),
      'myRole': myRole.toJson(),
      'roomCount': roomCount,
      'activeTaskCount': activeTaskCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrganizationOverview',
      'organization': organization.toJsonForProtocol(),
      'departments': departments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'invitations': invitations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'myRole': myRole.toJson(),
      'roomCount': roomCount,
      'activeTaskCount': activeTaskCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OrganizationOverviewImpl extends OrganizationOverview {
  _OrganizationOverviewImpl({
    required _irjtvpke.Organization organization,
    required List<_i30690kx.Department> departments,
    required List<_ium4dl39.OrganizationMember> members,
    required List<_i6br66rl.OrganizationInvitation> invitations,
    required _i6e9dcvd.OrgRole myRole,
    required int roomCount,
    required int activeTaskCount,
  }) : super._(
         organization: organization,
         departments: departments,
         members: members,
         invitations: invitations,
         myRole: myRole,
         roomCount: roomCount,
         activeTaskCount: activeTaskCount,
       );

  /// Returns a shallow copy of this [OrganizationOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrganizationOverview copyWith({
    _irjtvpke.Organization? organization,
    List<_i30690kx.Department>? departments,
    List<_ium4dl39.OrganizationMember>? members,
    List<_i6br66rl.OrganizationInvitation>? invitations,
    _i6e9dcvd.OrgRole? myRole,
    int? roomCount,
    int? activeTaskCount,
  }) {
    return OrganizationOverview(
      organization: organization ?? this.organization.copyWith(),
      departments:
          departments ?? this.departments.map((e0) => e0.copyWith()).toList(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
      invitations:
          invitations ?? this.invitations.map((e0) => e0.copyWith()).toList(),
      myRole: myRole ?? this.myRole,
      roomCount: roomCount ?? this.roomCount,
      activeTaskCount: activeTaskCount ?? this.activeTaskCount,
    );
  }
}
