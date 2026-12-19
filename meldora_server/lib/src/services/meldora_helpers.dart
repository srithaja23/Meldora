import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Shared server-side helpers for authorization, auditing, real-time events,
/// and profile provisioning.
class MeldoraHelpers {
  static final Random _secureRandom = Random.secure();
  static const String _codeChars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// Channel name for real-time updates within a specific room.
  static String roomChannel(int roomId) => 'meldora_room_$roomId';

  /// Channel name for user-specific real-time notifications.
  static String userChannel(UuidValue userId) => 'meldora_user_$userId';

  /// Returns the authenticated user's UUID or throws a [MeldoraException].
  static UuidValue requireUserId(Session session) {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw MeldoraException(
        code: 'unauthenticated',
        message: 'Authentication is required for this action.',
      );
    }
    return userId;
  }

  /// Generates a cryptographically secure alphanumeric join/invite code.
  static String generateCode({String prefix = 'MLD', int length = 6}) {
    final buffer = StringBuffer(prefix);
    if (prefix.isNotEmpty) buffer.write('-');
    for (var i = 0; i < length; i++) {
      buffer.write(_codeChars[_secureRandom.nextInt(_codeChars.length)]);
    }
    return buffer.toString();
  }

  /// Converts an organization name into a URL-safe unique slug base.
  static String slugify(String value) {
    final cleaned = value
        .toLowerCase()
        .trim()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    return cleaned.isEmpty ? 'org' : cleaned;
  }

  /// Fetches or automatically creates the [MeldoraProfile] for the current
  /// authenticated user.
  static Future<MeldoraProfile> ensureProfile(Session session) async {
    final userId = requireUserId(session);
    final existing = await MeldoraProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    if (existing != null) return existing;

    String displayName = 'MELDORA Member';
    String email = '';
    try {
      final userProfile = await session.authenticated?.userProfile(session);
      if (userProfile != null) {
        final rawName = userProfile.fullName ?? userProfile.userName;
        if (rawName != null && rawName.trim().isNotEmpty) {
          displayName = rawName.trim();
        } else if (userProfile.email != null && userProfile.email!.contains('@')) {
          displayName = userProfile.email!.split('@').first;
        }
        email = userProfile.email ?? '';
      }
    } catch (_) {
      // Fallback to default values if auth profile lookup is unavailable.
    }

    final now = DateTime.now().toUtc();
    return MeldoraProfile.db.insertRow(
      session,
      MeldoraProfile(
        authUserId: userId,
        displayName: displayName,
        email: email,
        designation: 'Member',
        defaultRole: OrgRole.employee,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Verifies that [userId] is an active member of [organizationId] and, if
  /// specified, holds one of [allowedRoles].
  static Future<OrganizationMember> requireOrgMember(
    Session session,
    int organizationId,
    UuidValue userId, {
    Set<OrgRole>? allowedRoles,
  }) async {
    final member = await OrganizationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.organizationId.equals(organizationId) &
          t.authUserId.equals(userId) &
          t.isActive.equals(true),
    );
    if (member == null) {
      throw MeldoraException(
        code: 'forbidden',
        message: 'You do not have access to this organization.',
      );
    }
    if (allowedRoles != null && !allowedRoles.contains(member.role)) {
      throw MeldoraException(
        code: 'insufficient_role',
        message: 'Your role (${member.role.name}) cannot perform this action.',
      );
    }
    return member;
  }

  /// Verifies that the current user can access [roomId] and returns both the
  /// [Room] and the caller's [RoomParticipant] record.
  static Future<(Room, RoomParticipant)> requireRoomParticipant(
    Session session,
    int roomId,
    UuidValue userId, {
    bool requireHostOrManager = false,
  }) async {
    final room = await Room.db.findById(session, roomId);
    if (room == null) {
      throw MeldoraException(
        code: 'room_not_found',
        message: 'Room not found.',
      );
    }

    final participant = await RoomParticipant.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.authUserId.equals(userId),
    );
    if (participant == null) {
      throw MeldoraException(
        code: 'not_participant',
        message: 'Join this room before accessing its collaboration workspace.',
      );
    }

    if (requireHostOrManager) {
      final isHost = room.hostUserId == userId || participant.isHost;
      final isManager =
          participant.role == OrgRole.administrator ||
          participant.role == OrgRole.manager;
      if (!isHost && !isManager) {
        throw MeldoraException(
          code: 'insufficient_role',
          message: 'Only the room host or a manager can perform this action.',
        );
      }
    }

    return (room, participant);
  }

  /// Persists a [RoomActivity] entry and broadcasts a real-time [RoomEvent].
  static Future<RoomActivity> recordActivity(
    Session session, {
    required int roomId,
    required UuidValue? actorUserId,
    required String actorName,
    required String eventType,
    required String summary,
    String? entityType,
    String? entityId,
    Map<String, dynamic>? payload,
  }) async {
    final now = DateTime.now().toUtc();
    final activity = await RoomActivity.db.insertRow(
      session,
      RoomActivity(
        roomId: roomId,
        actorUserId: actorUserId,
        actorName: actorName,
        eventType: eventType,
        summary: summary,
        entityType: entityType,
        entityId: entityId,
        createdAt: now,
      ),
    );

    final event = RoomEvent(
      roomId: roomId,
      eventType: eventType,
      payloadJson: jsonEncode({
        'activityId': activity.id,
        'summary': summary,
        'entityType': ?entityType,
        'entityId': ?entityId,
        ...?payload,
      }),
      actorName: actorName,
      timestamp: now,
    );

    await session.messages.postMessage(roomChannel(roomId), event);
    return activity;
  }

  /// Persists an [AuditLog] entry for governance and traceability.
  static Future<AuditLog> recordAudit(
    Session session, {
    int? organizationId,
    int? roomId,
    required UuidValue? actorUserId,
    required String actorName,
    required String action,
    required String resourceType,
    String? resourceId,
    required String details,
  }) {
    return AuditLog.db.insertRow(
      session,
      AuditLog(
        organizationId: organizationId,
        roomId: roomId,
        actorUserId: actorUserId,
        actorName: actorName,
        action: action,
        resourceType: resourceType,
        resourceId: resourceId,
        details: details,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Inserts a [NotificationItem] and notifies the recipient's live channel.
  static Future<NotificationItem> createNotification(
    Session session, {
    required UuidValue recipientUserId,
    int? organizationId,
    int? roomId,
    required NotificationType type,
    required String title,
    required String message,
  }) async {
    final item = await NotificationItem.db.insertRow(
      session,
      NotificationItem(
        recipientUserId: recipientUserId,
        organizationId: organizationId,
        roomId: roomId,
        type: type,
        title: title,
        message: message,
        isRead: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await session.messages.postMessage(userChannel(recipientUserId), item);
    return item;
  }

  /// Parses an active [CollectiveMoment] stored in [Room.activeMomentJson].
  static CollectiveMoment? parseActiveMoment(Room room) {
    final raw = room.activeMomentJson;
    if (raw == null || raw.isEmpty) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final endsAt = DateTime.parse(map['endsAt'] as String);
      final typeName = map['type'] as String? ?? 'countdown';
      final type = CollectiveMomentType.values.firstWhere(
        (e) => e.name == typeName,
        orElse: () => CollectiveMomentType.countdown,
      );
      return CollectiveMoment(
        roomId: room.id!,
        type: type,
        title: map['title'] as String? ?? '',
        message: map['message'] as String? ?? '',
        durationSeconds: (map['durationSeconds'] as num?)?.toInt() ?? 10,
        startsAt: DateTime.parse(map['startsAt'] as String),
        endsAt: endsAt,
        triggeredByName: map['triggeredByName'] as String? ?? 'Host',
        isActive: endsAt.isAfter(DateTime.now().toUtc()),
      );
    } catch (_) {
      return null;
    }
  }

  /// Returns all organization IDs the user belongs to.
  static Future<Set<int>> getUserOrganizationIds(
    Session session,
    UuidValue userId,
  ) async {
    final memberships = await OrganizationMember.db.find(
      session,
      where: (t) => t.authUserId.equals(userId) & t.isActive.equals(true),
    );
    return memberships.map((m) => m.organizationId).toSet();
  }

  /// Computes database-backed analytics for a user (optionally scoped to an org).
  static Future<AnalyticsSummary> computeAnalytics(
    Session session,
    UuidValue userId, {
    int? organizationId,
  }) async {
    final Set<int> orgIds;
    if (organizationId != null) {
      await requireOrgMember(session, organizationId, userId);
      orgIds = {organizationId};
    } else {
      orgIds = await getUserOrganizationIds(session, userId);
    }

    if (orgIds.isEmpty) {
      return AnalyticsSummary(
        totalRooms: 0,
        activeRooms: 0,
        totalParticipants: 0,
        ideasSubmitted: 0,
        decisionsTotal: 0,
        decisionsApproved: 0,
        tasksCreated: 0,
        tasksCompleted: 0,
        tasksPending: 0,
        tasksInProgress: 0,
        tasksBlocked: 0,
        tasksOverdue: 0,
        participationRate: 0,
        completionPercentage: 0,
        recentActivities: [],
      );
    }

    final rooms = await Room.db.find(
      session,
      where: (t) => t.organizationId.inSet(orgIds),
    );
    final roomIds = rooms.map((r) => r.id!).toSet();
    final activeRooms = rooms.where((r) => r.status == RoomStatus.active).length;

    if (roomIds.isEmpty) {
      return AnalyticsSummary(
        totalRooms: 0,
        activeRooms: 0,
        totalParticipants: 0,
        ideasSubmitted: 0,
        decisionsTotal: 0,
        decisionsApproved: 0,
        tasksCreated: 0,
        tasksCompleted: 0,
        tasksPending: 0,
        tasksInProgress: 0,
        tasksBlocked: 0,
        tasksOverdue: 0,
        participationRate: 0,
        completionPercentage: 0,
        recentActivities: [],
      );
    }

    final participants = await RoomParticipant.db.find(
      session,
      where: (t) => t.roomId.inSet(roomIds),
    );
    final ideas = await Idea.db.find(
      session,
      where: (t) => t.roomId.inSet(roomIds),
    );
    final decisions = await Decision.db.find(
      session,
      where: (t) => t.roomId.inSet(roomIds),
    );
    final tasks = await ActionTask.db.find(
      session,
      where: (t) => t.roomId.inSet(roomIds),
    );
    final recentActivities = await RoomActivity.db.find(
      session,
      where: (t) => t.roomId.inSet(roomIds),
      orderBy: (t) => t.createdAt.desc(),
      limit: 15,
    );

    final now = DateTime.now().toUtc();
    final approvedCount =
        decisions.where((d) => d.status == DecisionStatus.approved).length;
    final completedTasks =
        tasks.where((t) => t.status == TaskStatus.completed).length;
    final pendingTasks =
        tasks.where((t) => t.status == TaskStatus.pending).length;
    final inProgressTasks =
        tasks.where((t) => t.status == TaskStatus.inProgress).length;
    final blockedTasks =
        tasks.where((t) => t.status == TaskStatus.blocked).length;
    final overdueTasks = tasks
        .where(
          (t) =>
              t.status != TaskStatus.completed &&
              t.deadline != null &&
              t.deadline!.isBefore(now),
        )
        .length;

    final orgMembersCount = await OrganizationMember.db.count(
      session,
      where: (t) => t.organizationId.inSet(orgIds) & t.isActive.equals(true),
    );
    final distinctParticipants =
        participants.map((p) => p.authUserId).toSet().length;
    final participationRate = orgMembersCount == 0
        ? 0.0
        : (distinctParticipants / orgMembersCount * 100).clamp(0.0, 100.0);
    final completionPct = tasks.isEmpty
        ? 0.0
        : (completedTasks / tasks.length * 100).clamp(0.0, 100.0);

    return AnalyticsSummary(
      totalRooms: rooms.length,
      activeRooms: activeRooms,
      totalParticipants: distinctParticipants,
      ideasSubmitted: ideas.length,
      decisionsTotal: decisions.length,
      decisionsApproved: approvedCount,
      tasksCreated: tasks.length,
      tasksCompleted: completedTasks,
      tasksPending: pendingTasks,
      tasksInProgress: inProgressTasks,
      tasksBlocked: blockedTasks,
      tasksOverdue: overdueTasks,
      participationRate: double.parse(participationRate.toStringAsFixed(1)),
      completionPercentage: double.parse(completionPct.toStringAsFixed(1)),
      recentActivities: recentActivities,
    );
  }
}
