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
import 'action_task.dart' as _ig2ulro6;
import 'analytics_summary.dart' as _imwg2wcc;
import 'decision.dart' as _idri5ky4;
import 'meldora_profile.dart' as _imhqdorf;
import 'organization.dart' as _irjtvpke;
import 'room.dart' as _ieflxecy;
import 'room_activity.dart' as _ip21nigz;

abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.profile,
    this.activeOrganization,
    required this.organizations,
    required this.myRooms,
    required this.activeRooms,
    required this.pendingDecisions,
    required this.myTasks,
    required this.recentActivities,
    required this.unreadNotifications,
    required this.analytics,
  });

  factory DashboardSummary({
    required _imhqdorf.MeldoraProfile profile,
    _irjtvpke.Organization? activeOrganization,
    required List<_irjtvpke.Organization> organizations,
    required List<_ieflxecy.Room> myRooms,
    required List<_ieflxecy.Room> activeRooms,
    required List<_idri5ky4.Decision> pendingDecisions,
    required List<_ig2ulro6.ActionTask> myTasks,
    required List<_ip21nigz.RoomActivity> recentActivities,
    required int unreadNotifications,
    required _imwg2wcc.AnalyticsSummary analytics,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      profile: _i473bl17.Protocol().deserialize<_imhqdorf.MeldoraProfile>(
        jsonSerialization['profile'],
      ),
      activeOrganization: jsonSerialization['activeOrganization'] == null
          ? null
          : _i473bl17.Protocol().deserialize<_irjtvpke.Organization>(
              jsonSerialization['activeOrganization'],
            ),
      organizations: _i473bl17.Protocol()
          .deserialize<List<_irjtvpke.Organization>>(
            jsonSerialization['organizations'],
          ),
      myRooms: _i473bl17.Protocol().deserialize<List<_ieflxecy.Room>>(
        jsonSerialization['myRooms'],
      ),
      activeRooms: _i473bl17.Protocol().deserialize<List<_ieflxecy.Room>>(
        jsonSerialization['activeRooms'],
      ),
      pendingDecisions: _i473bl17.Protocol()
          .deserialize<List<_idri5ky4.Decision>>(
            jsonSerialization['pendingDecisions'],
          ),
      myTasks: _i473bl17.Protocol().deserialize<List<_ig2ulro6.ActionTask>>(
        jsonSerialization['myTasks'],
      ),
      recentActivities: _i473bl17.Protocol()
          .deserialize<List<_ip21nigz.RoomActivity>>(
            jsonSerialization['recentActivities'],
          ),
      unreadNotifications: jsonSerialization['unreadNotifications'] as int,
      analytics: _i473bl17.Protocol().deserialize<_imwg2wcc.AnalyticsSummary>(
        jsonSerialization['analytics'],
      ),
    );
  }

  _imhqdorf.MeldoraProfile profile;

  _irjtvpke.Organization? activeOrganization;

  List<_irjtvpke.Organization> organizations;

  List<_ieflxecy.Room> myRooms;

  List<_ieflxecy.Room> activeRooms;

  List<_idri5ky4.Decision> pendingDecisions;

  List<_ig2ulro6.ActionTask> myTasks;

  List<_ip21nigz.RoomActivity> recentActivities;

  int unreadNotifications;

  _imwg2wcc.AnalyticsSummary analytics;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    _imhqdorf.MeldoraProfile? profile,
    _irjtvpke.Organization? activeOrganization =
        const _UndefinedDashboardSummary$activeOrganization(),
    List<_irjtvpke.Organization>? organizations,
    List<_ieflxecy.Room>? myRooms,
    List<_ieflxecy.Room>? activeRooms,
    List<_idri5ky4.Decision>? pendingDecisions,
    List<_ig2ulro6.ActionTask>? myTasks,
    List<_ip21nigz.RoomActivity>? recentActivities,
    int? unreadNotifications,
    _imwg2wcc.AnalyticsSummary? analytics,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'profile': profile.toJson(),
      if (activeOrganization != null)
        'activeOrganization': activeOrganization?.toJson(),
      'organizations': organizations.toJson(valueToJson: (v) => v.toJson()),
      'myRooms': myRooms.toJson(valueToJson: (v) => v.toJson()),
      'activeRooms': activeRooms.toJson(valueToJson: (v) => v.toJson()),
      'pendingDecisions': pendingDecisions.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'myTasks': myTasks.toJson(valueToJson: (v) => v.toJson()),
      'recentActivities': recentActivities.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'unreadNotifications': unreadNotifications,
      'analytics': analytics.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'profile': profile.toJsonForProtocol(),
      if (activeOrganization != null)
        'activeOrganization': activeOrganization?.toJsonForProtocol(),
      'organizations': organizations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'myRooms': myRooms.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'activeRooms': activeRooms.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'pendingDecisions': pendingDecisions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'myTasks': myTasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'recentActivities': recentActivities.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'unreadNotifications': unreadNotifications,
      'analytics': analytics.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDashboardSummary$activeOrganization
    extends _isc.UndefinedSentinel
    implements _irjtvpke.Organization {
  const _UndefinedDashboardSummary$activeOrganization();
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required _imhqdorf.MeldoraProfile profile,
    _irjtvpke.Organization? activeOrganization,
    required List<_irjtvpke.Organization> organizations,
    required List<_ieflxecy.Room> myRooms,
    required List<_ieflxecy.Room> activeRooms,
    required List<_idri5ky4.Decision> pendingDecisions,
    required List<_ig2ulro6.ActionTask> myTasks,
    required List<_ip21nigz.RoomActivity> recentActivities,
    required int unreadNotifications,
    required _imwg2wcc.AnalyticsSummary analytics,
  }) : super._(
         profile: profile,
         activeOrganization: activeOrganization,
         organizations: organizations,
         myRooms: myRooms,
         activeRooms: activeRooms,
         pendingDecisions: pendingDecisions,
         myTasks: myTasks,
         recentActivities: recentActivities,
         unreadNotifications: unreadNotifications,
         analytics: analytics,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    _imhqdorf.MeldoraProfile? profile,
    _irjtvpke.Organization? activeOrganization =
        const _UndefinedDashboardSummary$activeOrganization(),
    List<_irjtvpke.Organization>? organizations,
    List<_ieflxecy.Room>? myRooms,
    List<_ieflxecy.Room>? activeRooms,
    List<_idri5ky4.Decision>? pendingDecisions,
    List<_ig2ulro6.ActionTask>? myTasks,
    List<_ip21nigz.RoomActivity>? recentActivities,
    int? unreadNotifications,
    _imwg2wcc.AnalyticsSummary? analytics,
  }) {
    return DashboardSummary(
      profile: profile ?? this.profile.copyWith(),
      activeOrganization: activeOrganization is _isc.UndefinedSentinel
          ? this.activeOrganization?.copyWith()
          : activeOrganization,
      organizations:
          organizations ??
          this.organizations.map((e0) => e0.copyWith()).toList(),
      myRooms: myRooms ?? this.myRooms.map((e0) => e0.copyWith()).toList(),
      activeRooms:
          activeRooms ?? this.activeRooms.map((e0) => e0.copyWith()).toList(),
      pendingDecisions:
          pendingDecisions ??
          this.pendingDecisions.map((e0) => e0.copyWith()).toList(),
      myTasks: myTasks ?? this.myTasks.map((e0) => e0.copyWith()).toList(),
      recentActivities:
          recentActivities ??
          this.recentActivities.map((e0) => e0.copyWith()).toList(),
      unreadNotifications: unreadNotifications ?? this.unreadNotifications,
      analytics: analytics ?? this.analytics.copyWith(),
    );
  }
}
