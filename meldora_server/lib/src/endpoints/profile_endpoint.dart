import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/meldora_helpers.dart';

/// Manages the authenticated user's profile and main dashboard summary.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns (or provisions on first login) the signed-in user's profile.
  Future<MeldoraProfile> getMyProfile(Session session) async {
    return MeldoraHelpers.ensureProfile(session);
  }

  /// Updates mutable profile details for the signed-in user.
  Future<MeldoraProfile> updateProfile(
    Session session, {
    String? displayName,
    String? designation,
    String? avatarUrl,
    int? activeOrganizationId,
    int? departmentId,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    var profile = await MeldoraHelpers.ensureProfile(session);

    if (activeOrganizationId != null) {
      await MeldoraHelpers.requireOrgMember(
        session,
        activeOrganizationId,
        userId,
      );
    }

    profile = profile.copyWith(
      displayName: displayName != null && displayName.trim().isNotEmpty
          ? displayName.trim()
          : profile.displayName,
      designation: designation != null && designation.trim().isNotEmpty
          ? designation.trim()
          : profile.designation,
      avatarUrl: avatarUrl ?? profile.avatarUrl,
      activeOrganizationId:
          activeOrganizationId ?? profile.activeOrganizationId,
      departmentId: departmentId ?? profile.departmentId,
      updatedAt: DateTime.now().toUtc(),
    );

    final updated = await MeldoraProfile.db.updateRow(session, profile);

    if (displayName != null && displayName.trim().isNotEmpty) {
      final memberships = await OrganizationMember.db.find(
        session,
        where: (t) => t.authUserId.equals(userId),
      );
      for (final m in memberships) {
        await OrganizationMember.db.updateRow(
          session,
          m.copyWith(
            displayName: updated.displayName,
            designation: updated.designation,
          ),
        );
      }
    }

    return updated;
  }

  /// Returns real database-backed data for the MELDORA home dashboard.
  Future<DashboardSummary> getDashboardSummary(Session session) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final profile = await MeldoraHelpers.ensureProfile(session);

    final memberships = await OrganizationMember.db.find(
      session,
      where: (t) => t.authUserId.equals(userId) & t.isActive.equals(true),
    );
    final orgIds = memberships.map((m) => m.organizationId).toSet();

    final organizations = orgIds.isEmpty
        ? <Organization>[]
        : await Organization.db.find(
            session,
            where: (t) => t.id.inSet(orgIds),
            orderBy: (t) => t.createdAt.desc(),
          );

    Organization? activeOrg;
    if (profile.activeOrganizationId != null) {
      activeOrg = organizations
          .where((o) => o.id == profile.activeOrganizationId)
          .firstOrNull;
    }
    activeOrg ??= organizations.firstOrNull;

    final participations = await RoomParticipant.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    final joinedRoomIds = participations.map((p) => p.roomId).toSet();

    final myRooms = joinedRoomIds.isEmpty
        ? <Room>[]
        : await Room.db.find(
            session,
            where: (t) => t.id.inSet(joinedRoomIds),
            orderBy: (t) => t.updatedAt.desc(),
            limit: 20,
          );

    final activeRooms = orgIds.isEmpty
        ? myRooms.where((r) => r.status == RoomStatus.active).toList()
        : await Room.db.find(
            session,
            where: (t) =>
                (t.organizationId.inSet(orgIds) |
                    (joinedRoomIds.isEmpty
                        ? t.id.equals(-1)
                        : t.id.inSet(joinedRoomIds))) &
                t.status.equals(RoomStatus.active),
            orderBy: (t) => t.updatedAt.desc(),
            limit: 20,
          );

    final accessibleRoomIds = {
      ...myRooms.map((r) => r.id!),
      ...activeRooms.map((r) => r.id!),
    };

    final pendingDecisions = accessibleRoomIds.isEmpty
        ? <Decision>[]
        : await Decision.db.find(
            session,
            where: (t) =>
                t.roomId.inSet(accessibleRoomIds) &
                t.status.equals(DecisionStatus.pending),
            orderBy: (t) => t.createdAt.desc(),
            limit: 10,
          );

    final myTasks = await ActionTask.db.find(
      session,
      where: (t) =>
          t.assigneeUserId.equals(userId) | t.createdByUserId.equals(userId),
      orderBy: (t) => t.updatedAt.desc(),
      limit: 15,
    );

    final recentActivities = accessibleRoomIds.isEmpty
        ? <RoomActivity>[]
        : await RoomActivity.db.find(
            session,
            where: (t) => t.roomId.inSet(accessibleRoomIds),
            orderBy: (t) => t.createdAt.desc(),
            limit: 15,
          );

    final unreadNotifications = await NotificationItem.db.count(
      session,
      where: (t) =>
          t.recipientUserId.equals(userId) & t.isRead.equals(false),
    );

    final analytics = await MeldoraHelpers.computeAnalytics(
      session,
      userId,
      organizationId: activeOrg?.id,
    );

    return DashboardSummary(
      profile: profile,
      activeOrganization: activeOrg,
      organizations: organizations,
      myRooms: myRooms,
      activeRooms: activeRooms,
      pendingDecisions: pendingDecisions,
      myTasks: myTasks,
      recentActivities: recentActivities,
      unreadNotifications: unreadNotifications,
      analytics: analytics,
    );
  }
}
