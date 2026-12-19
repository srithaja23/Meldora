import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/meldora_helpers.dart';

/// Database-backed analytics, notifications, audit logs, and optional AI insights.
class AnalyticsEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns live database-computed metrics for the user's organizations.
  Future<AnalyticsSummary> getAnalyticsSummary(
    Session session, {
    int? organizationId,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    return MeldoraHelpers.computeAnalytics(
      session,
      userId,
      organizationId: organizationId,
    );
  }

  /// Lists notifications belonging to the signed-in user.
  Future<List<NotificationItem>> listNotifications(
    Session session, {
    bool unreadOnly = false,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    return NotificationItem.db.find(
      session,
      where: (t) => unreadOnly
          ? t.recipientUserId.equals(userId) & t.isRead.equals(false)
          : t.recipientUserId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }

  /// Marks a single notification as read (ownership verified).
  Future<NotificationItem> markNotificationRead(
    Session session,
    int notificationId,
  ) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final item = await NotificationItem.db.findById(session, notificationId);
    if (item == null || item.recipientUserId != userId) {
      throw MeldoraException(
        code: 'not_found',
        message: 'Notification not found.',
      );
    }
    return NotificationItem.db.updateRow(session, item.copyWith(isRead: true));
  }

  /// Marks all notifications for the current user as read.
  Future<void> markAllNotificationsRead(Session session) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final unread = await NotificationItem.db.find(
      session,
      where: (t) =>
          t.recipientUserId.equals(userId) & t.isRead.equals(false),
    );
    for (final item in unread) {
      await NotificationItem.db.updateRow(session, item.copyWith(isRead: true));
    }
  }

  /// Lists audit logs scoped to authorized organizations or rooms.
  Future<List<AuditLog>> listAuditLogs(
    Session session, {
    int? organizationId,
    int? roomId,
    int limit = 50,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    if (roomId != null) {
      await MeldoraHelpers.requireRoomParticipant(session, roomId, userId);
      return AuditLog.db.find(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.createdAt.desc(),
        limit: limit.clamp(1, 200),
      );
    }
    if (organizationId != null) {
      await MeldoraHelpers.requireOrgMember(session, organizationId, userId);
      return AuditLog.db.find(
        session,
        where: (t) => t.organizationId.equals(organizationId),
        orderBy: (t) => t.createdAt.desc(),
        limit: limit.clamp(1, 200),
      );
    }

    final orgIds = await MeldoraHelpers.getUserOrganizationIds(session, userId);
    if (orgIds.isEmpty) return [];
    return AuditLog.db.find(
      session,
      where: (t) => t.organizationId.inSet(orgIds),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit.clamp(1, 200),
    );
  }

  /// Optional AI intelligence summary. Gracefully reports unavailable when no
  /// server-side AI credentials are configured.
  Future<AiSummaryResult> summarizeRoomWithAi(
    Session session,
    int roomId,
  ) async {
    final userId = MeldoraHelpers.requireUserId(session);
    await MeldoraHelpers.requireRoomParticipant(session, roomId, userId);

    final apiKey = session.passwords['openaiApiKey'] ??
        session.passwords['geminiApiKey'];
    if (apiKey == null || apiKey.isEmpty) {
      return AiSummaryResult(
        available: false,
        message:
            'AI intelligence is optional and no server-side AI API key is configured. All core Collective Action Engine features work without AI.',
        extractedIdeas: [],
        suggestedTasks: [],
      );
    }

    return AiSummaryResult(
      available: false,
      message: 'AI summarization adapter is not enabled in this environment.',
      extractedIdeas: [],
      suggestedTasks: [],
    );
  }
}
