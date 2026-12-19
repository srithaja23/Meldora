import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/meldora_helpers.dart';

/// Shared collaboration room lifecycle, join validation, and real-time streaming.
class RoomEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates a new collaboration room with a cryptographically unique join code.
  Future<Room> createRoom(
    Session session, {
    required int organizationId,
    int? departmentId,
    required String name,
    required String description,
    required RoomCategory category,
    int capacity = 50,
    RoomVisibility visibility = RoomVisibility.organization,
    bool allowGuestJoin = false,
    bool allowParticipantIdeas = true,
    bool allowParticipantComments = true,
    DateTime? expiresAt,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final profile = await MeldoraHelpers.ensureProfile(session);
    final member = await MeldoraHelpers.requireOrgMember(
      session,
      organizationId,
      userId,
    );

    final trimmedName = name.trim();
    if (trimmedName.length < 3) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'Room name must be at least 3 characters.',
      );
    }
    if (capacity < 2 || capacity > 500) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'Room capacity must be between 2 and 500 participants.',
      );
    }

    String roomCode = MeldoraHelpers.generateCode(prefix: 'MLD', length: 6);
    for (var attempt = 0; attempt < 5; attempt++) {
      final exists = await Room.db.findFirstRow(
        session,
        where: (t) => t.roomCode.equals(roomCode),
      );
      if (exists == null) break;
      roomCode = MeldoraHelpers.generateCode(prefix: 'MLD', length: 6);
    }

    final now = DateTime.now().toUtc();
    final room = await session.db.transaction((tx) async {
      final created = await Room.db.insertRow(
        session,
        Room(
          organizationId: organizationId,
          departmentId: departmentId ?? member.departmentId,
          name: trimmedName,
          description: description.trim(),
          category: category,
          roomCode: roomCode,
          hostUserId: userId,
          hostName: profile.displayName,
          capacity: capacity,
          visibility: visibility,
          allowGuestJoin: allowGuestJoin,
          allowParticipantIdeas: allowParticipantIdeas,
          allowParticipantComments: allowParticipantComments,
          status: RoomStatus.active,
          expiresAt: expiresAt?.toUtc(),
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await RoomParticipant.db.insertRow(
        session,
        RoomParticipant(
          roomId: created.id!,
          authUserId: userId,
          displayName: profile.displayName,
          email: profile.email,
          role: member.role,
          isHost: true,
          isOnline: true,
          joinedAt: now,
          lastSeenAt: now,
        ),
        transaction: tx,
      );

      return created;
    });

    await MeldoraHelpers.recordActivity(
      session,
      roomId: room.id!,
      actorUserId: userId,
      actorName: profile.displayName,
      eventType: 'room_created',
      summary: '${profile.displayName} created room "${room.name}".',
      entityType: 'room',
      entityId: room.id.toString(),
    );
    await MeldoraHelpers.recordAudit(
      session,
      organizationId: organizationId,
      roomId: room.id,
      actorUserId: userId,
      actorName: profile.displayName,
      action: 'room_created',
      resourceType: 'room',
      resourceId: room.id.toString(),
      details: 'Created room "${room.name}" with code ${room.roomCode}.',
    );
    return room;
  }

  /// Lists rooms accessible to the signed-in user.
  Future<List<Room>> listRooms(
    Session session, {
    int? organizationId,
    RoomStatus? status,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final orgIds = organizationId != null
        ? {
            (await MeldoraHelpers.requireOrgMember(
              session,
              organizationId,
              userId,
            )).organizationId,
          }
        : await MeldoraHelpers.getUserOrganizationIds(session, userId);

    final joined = await RoomParticipant.db.find(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    final joinedIds = joined.map((p) => p.roomId).toSet();

    if (orgIds.isEmpty && joinedIds.isEmpty) return [];

    return Room.db.find(
      session,
      where: (t) {
        Expression access;
        if (orgIds.isNotEmpty && joinedIds.isNotEmpty) {
          access = t.organizationId.inSet(orgIds) | t.id.inSet(joinedIds);
        } else if (orgIds.isNotEmpty) {
          access = t.organizationId.inSet(orgIds);
        } else {
          access = t.id.inSet(joinedIds);
        }
        return status != null ? access & t.status.equals(status) : access;
      },
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  /// Joins an existing room by its unique code (validating expiry, capacity,
  /// visibility, and duplicate membership).
  Future<RoomSnapshot> joinRoom(
    Session session,
    String roomCode,
  ) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final profile = await MeldoraHelpers.ensureProfile(session);
    final code = roomCode.trim().toUpperCase();

    final room = await Room.db.findFirstRow(
      session,
      where: (t) => t.roomCode.equals(code),
    );
    if (room == null) {
      throw MeldoraException(
        code: 'invalid_code',
        message: 'No room matches code "$code".',
      );
    }
    if (room.status != RoomStatus.active) {
      throw MeldoraException(
        code: 'room_closed',
        message: 'This room is no longer accepting participants.',
      );
    }
    if (room.expiresAt != null &&
        room.expiresAt!.isBefore(DateTime.now().toUtc())) {
      throw MeldoraException(
        code: 'room_expired',
        message: 'This room has expired.',
      );
    }

    final existingParticipant = await RoomParticipant.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(room.id!) & t.authUserId.equals(userId),
    );

    final orgMember = await OrganizationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.organizationId.equals(room.organizationId) &
          t.authUserId.equals(userId) &
          t.isActive.equals(true),
    );

    if (existingParticipant == null) {
      if (orgMember == null && !room.allowGuestJoin &&
          room.visibility != RoomVisibility.publicLink) {
        throw MeldoraException(
          code: 'access_denied',
          message:
              'This room is restricted to members of its organization.',
        );
      }

      final currentCount = await RoomParticipant.db.count(
        session,
        where: (t) => t.roomId.equals(room.id!),
      );
      if (currentCount >= room.capacity) {
        throw MeldoraException(
          code: 'room_full',
          message: 'This room has reached its maximum capacity of ${room.capacity}.',
        );
      }

      final now = DateTime.now().toUtc();
      await RoomParticipant.db.insertRow(
        session,
        RoomParticipant(
          roomId: room.id!,
          authUserId: userId,
          displayName: profile.displayName,
          email: profile.email,
          role: orgMember?.role ?? OrgRole.guest,
          isHost: room.hostUserId == userId,
          isOnline: true,
          joinedAt: now,
          lastSeenAt: now,
        ),
      );

      await Room.db.updateRow(session, room.copyWith(updatedAt: now));

      await MeldoraHelpers.recordActivity(
        session,
        roomId: room.id!,
        actorUserId: userId,
        actorName: profile.displayName,
        eventType: 'participant_joined',
        summary: '${profile.displayName} joined the room.',
        entityType: 'participant',
        entityId: userId.toString(),
      );
    } else {
      final now = DateTime.now().toUtc();
      await RoomParticipant.db.updateRow(
        session,
        existingParticipant.copyWith(
          displayName: profile.displayName,
          isOnline: true,
          lastSeenAt: now,
        ),
      );
      await MeldoraHelpers.recordActivity(
        session,
        roomId: room.id!,
        actorUserId: userId,
        actorName: profile.displayName,
        eventType: 'participant_joined',
        summary: '${profile.displayName} reconnected.',
        entityType: 'participant',
        entityId: userId.toString(),
      );
    }

    return getRoomSnapshot(session, room.id!);
  }

  /// Marks the caller as offline / left in the room.
  Future<void> leaveRoom(Session session, int roomId) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (_, participant) =
        await MeldoraHelpers.requireRoomParticipant(session, roomId, userId);

    await RoomParticipant.db.updateRow(
      session,
      participant.copyWith(
        isOnline: false,
        lastSeenAt: DateTime.now().toUtc(),
      ),
    );
    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: participant.displayName,
      eventType: 'participant_left',
      summary: '${participant.displayName} left the room.',
      entityType: 'participant',
      entityId: userId.toString(),
    );
  }

  /// Returns the complete authoritative state of a room.
  Future<RoomSnapshot> getRoomSnapshot(Session session, int roomId) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, _) =
        await MeldoraHelpers.requireRoomParticipant(session, roomId, userId);

    final participants = await RoomParticipant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.joinedAt,
    );
    final challenges = await Challenge.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final ideas = await Idea.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.supportCount.desc(),
    );
    final votingSessions = await VotingSession.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final sessionIds = votingSessions.map((s) => s.id!).toSet();
    final votingOptions = sessionIds.isEmpty
        ? <VotingOption>[]
        : await VotingOption.db.find(
            session,
            where: (t) => t.votingSessionId.inSet(sessionIds),
            orderBy: (t) => t.displayOrder,
          );
    final decisions = await Decision.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final tasks = await ActionTask.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final messages = await DiscussionMessage.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 100,
    );
    final activities = await RoomActivity.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );

    final ideaIds = ideas.map((i) => i.id!).toSet();
    final mySupports = ideaIds.isEmpty
        ? <IdeaSupport>[]
        : await IdeaSupport.db.find(
            session,
            where: (t) => t.ideaId.inSet(ideaIds) & t.userId.equals(userId),
          );

    final myVotes = sessionIds.isEmpty
        ? <Vote>[]
        : await Vote.db.find(
            session,
            where: (t) =>
                t.votingSessionId.inSet(sessionIds) &
                t.voterUserId.equals(userId),
          );

    return RoomSnapshot(
      room: room,
      participants: participants,
      challenges: challenges,
      ideas: ideas,
      votingSessions: votingSessions,
      votingOptions: votingOptions,
      decisions: decisions,
      tasks: tasks,
      messages: messages,
      activities: activities,
      mySupportedIdeaIds: mySupports.map((s) => s.ideaId).toList(),
      myVotedOptionIds: myVotes.map((v) => v.optionId).toList(),
      activeMoment: MeldoraHelpers.parseActiveMoment(room),
    );
  }

  /// Updates room status (host or manager only).
  Future<Room> updateRoomStatus(
    Session session, {
    required int roomId,
    required RoomStatus status,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      roomId,
      userId,
      requireHostOrManager: true,
    );

    final updated = await Room.db.updateRow(
      session,
      room.copyWith(status: status, updatedAt: DateTime.now().toUtc()),
    );
    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'room_status_changed',
      summary: 'Room status changed to ${status.name}.',
      entityType: 'room',
      entityId: roomId.toString(),
    );
    await MeldoraHelpers.recordAudit(
      session,
      organizationId: room.organizationId,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      action: 'room_status_changed',
      resourceType: 'room',
      resourceId: roomId.toString(),
      details: 'Changed room status to ${status.name}.',
    );
    return updated;
  }

  /// Updates room settings (host or manager only).
  Future<Room> updateRoomSettings(
    Session session, {
    required int roomId,
    int? capacity,
    bool? allowParticipantIdeas,
    bool? allowParticipantComments,
    bool? allowGuestJoin,
    DateTime? expiresAt,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      roomId,
      userId,
      requireHostOrManager: true,
    );

    if (capacity != null && (capacity < 2 || capacity > 500)) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'Capacity must be between 2 and 500.',
      );
    }

    final updated = await Room.db.updateRow(
      session,
      room.copyWith(
        capacity: capacity ?? room.capacity,
        allowParticipantIdeas:
            allowParticipantIdeas ?? room.allowParticipantIdeas,
        allowParticipantComments:
            allowParticipantComments ?? room.allowParticipantComments,
        allowGuestJoin: allowGuestJoin ?? room.allowGuestJoin,
        expiresAt: expiresAt?.toUtc() ?? room.expiresAt,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'room_settings_updated',
      summary: '${actor.displayName} updated room settings.',
      entityType: 'room',
      entityId: roomId.toString(),
    );
    return updated;
  }

  /// Real-time WebSocket stream of authoritative events inside [roomId].
  Stream<RoomEvent> watchRoom(Session session, int roomId) async* {
    final userId = MeldoraHelpers.requireUserId(session);
    await MeldoraHelpers.requireRoomParticipant(session, roomId, userId);

    final stream = session.messages.createStream<RoomEvent>(
      MeldoraHelpers.roomChannel(roomId),
    );
    await for (final event in stream) {
      yield event;
    }
  }
}
