import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/meldora_helpers.dart';

/// Task generation, assignment, execution progress, and task comments.
class TaskEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates an actionable task (optionally linked to an approved decision).
  Future<ActionTask> createTask(
    Session session, {
    required int roomId,
    int? decisionId,
    required String title,
    required String description,
    UuidValue? assigneeUserId,
    PriorityLevel priority = PriorityLevel.medium,
    DateTime? deadline,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      roomId,
      userId,
    );

    String? assigneeName;
    if (assigneeUserId != null) {
      final p = await RoomParticipant.db.findFirstRow(
        session,
        where: (t) =>
            t.roomId.equals(roomId) & t.authUserId.equals(assigneeUserId),
      );
      assigneeName = p?.displayName;
      if (assigneeName == null) {
        final prof = await MeldoraProfile.db.findFirstRow(
          session,
          where: (t) => t.authUserId.equals(assigneeUserId),
        );
        assigneeName = prof?.displayName;
      }
    }

    final now = DateTime.now().toUtc();
    final task = await ActionTask.db.insertRow(
      session,
      ActionTask(
        roomId: roomId,
        organizationId: room.organizationId,
        decisionId: decisionId,
        title: title.trim(),
        description: description.trim(),
        assigneeUserId: assigneeUserId,
        assigneeName: assigneeName,
        createdByUserId: userId,
        priority: priority,
        status: TaskStatus.pending,
        deadline: deadline?.toUtc(),
        progressPercent: 0,
        createdAt: now,
        updatedAt: now,
      ),
    );

    if (assigneeUserId != null && assigneeUserId != userId) {
      await MeldoraHelpers.createNotification(
        session,
        recipientUserId: assigneeUserId,
        organizationId: room.organizationId,
        roomId: roomId,
        type: NotificationType.taskAssigned,
        title: 'New task assigned',
        message: '"${task.title}" in ${room.name}.',
      );
    }

    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'task_created',
      summary: 'Created task "${task.title}".',
      entityType: 'task',
      entityId: task.id.toString(),
    );
    await MeldoraHelpers.recordAudit(
      session,
      organizationId: room.organizationId,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      action: 'task_created',
      resourceType: 'action_task',
      resourceId: task.id.toString(),
      details: 'Created task "${task.title}" assigned to ${assigneeName ?? "unassigned"}.',
    );
    return task;
  }

  /// Lists tasks assigned to or created by the signed-in user.
  Future<List<ActionTask>> listMyTasks(
    Session session, {
    TaskStatus? status,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    return ActionTask.db.find(
      session,
      where: (t) {
        final mine =
            t.assigneeUserId.equals(userId) | t.createdByUserId.equals(userId);
        return status != null ? mine & t.status.equals(status) : mine;
      },
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  /// Lists all tasks within a room (requires room membership).
  Future<List<ActionTask>> listRoomTasks(Session session, int roomId) async {
    final userId = MeldoraHelpers.requireUserId(session);
    await MeldoraHelpers.requireRoomParticipant(session, roomId, userId);
    return ActionTask.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Lists all tasks within an organization (requires org membership).
  Future<List<ActionTask>> listOrganizationTasks(
    Session session,
    int organizationId,
  ) async {
    final userId = MeldoraHelpers.requireUserId(session);
    await MeldoraHelpers.requireOrgMember(session, organizationId, userId);
    return ActionTask.db.find(
      session,
      where: (t) => t.organizationId.equals(organizationId),
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  /// Updates task status and execution progress.
  Future<ActionTask> updateTaskStatus(
    Session session, {
    required int taskId,
    required TaskStatus status,
    int? progressPercent,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final task = await ActionTask.db.findById(session, taskId);
    if (task == null) {
      throw MeldoraException(code: 'not_found', message: 'Task not found.');
    }
    final (_, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      task.roomId,
      userId,
    );

    final now = DateTime.now().toUtc();
    final progress = status == TaskStatus.completed
        ? 100
        : (progressPercent?.clamp(0, 99) ??
              (status == TaskStatus.inProgress ? 50 : task.progressPercent));

    final updated = await ActionTask.db.updateRow(
      session,
      task.copyWith(
        status: status,
        progressPercent: progress,
        updatedAt: now,
        completedAt: status == TaskStatus.completed ? now : null,
      ),
    );

    await MeldoraHelpers.recordActivity(
      session,
      roomId: task.roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'task_updated',
      summary: '${actor.displayName} moved "${task.title}" to ${status.name}.',
      entityType: 'task',
      entityId: taskId.toString(),
    );
    return updated;
  }

  /// Assigns or reassigns a task to a participant.
  Future<ActionTask> assignTask(
    Session session, {
    required int taskId,
    required UuidValue assigneeUserId,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final task = await ActionTask.db.findById(session, taskId);
    if (task == null) {
      throw MeldoraException(code: 'not_found', message: 'Task not found.');
    }
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      task.roomId,
      userId,
      requireHostOrManager: true,
    );

    final assignee = await RoomParticipant.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(task.roomId) & t.authUserId.equals(assigneeUserId),
    );
    final assigneeName = assignee?.displayName ?? 'Team Member';

    final updated = await ActionTask.db.updateRow(
      session,
      task.copyWith(
        assigneeUserId: assigneeUserId,
        assigneeName: assigneeName,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    if (assigneeUserId != userId) {
      await MeldoraHelpers.createNotification(
        session,
        recipientUserId: assigneeUserId,
        organizationId: room.organizationId,
        roomId: room.id,
        type: NotificationType.taskReassigned,
        title: 'Task reassigned to you',
        message: '"${task.title}" in ${room.name}.',
      );
    }

    await MeldoraHelpers.recordActivity(
      session,
      roomId: task.roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'task_updated',
      summary: 'Assigned "${task.title}" to $assigneeName.',
      entityType: 'task',
      entityId: taskId.toString(),
    );
    return updated;
  }

  /// Adds a comment to a task.
  Future<TaskComment> addTaskComment(
    Session session, {
    required int taskId,
    required String content,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final task = await ActionTask.db.findById(session, taskId);
    if (task == null) {
      throw MeldoraException(code: 'not_found', message: 'Task not found.');
    }
    final (_, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      task.roomId,
      userId,
    );
    return TaskComment.db.insertRow(
      session,
      TaskComment(
        taskId: taskId,
        authorUserId: userId,
        authorName: actor.displayName,
        content: content.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Lists comments on a task.
  Future<List<TaskComment>> listTaskComments(
    Session session,
    int taskId,
  ) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final task = await ActionTask.db.findById(session, taskId);
    if (task == null) return [];
    await MeldoraHelpers.requireRoomParticipant(session, task.roomId, userId);
    return TaskComment.db.find(
      session,
      where: (t) => t.taskId.equals(taskId),
      orderBy: (t) => t.createdAt,
    );
  }
}
