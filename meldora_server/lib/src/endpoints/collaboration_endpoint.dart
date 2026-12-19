import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/meldora_helpers.dart';

/// Collective Action Engine: challenges, ideas, discussions, live voting,
/// decisions, outcome summaries, and synchronized collective moments.
class CollaborationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Step 1: Introduce a business challenge in a room.
  Future<Challenge> createChallenge(
    Session session, {
    required int roomId,
    required String title,
    required String description,
    PriorityLevel priority = PriorityLevel.medium,
    DateTime? deadline,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      roomId,
      userId,
      requireHostOrManager: true,
    );

    final now = DateTime.now().toUtc();
    final challenge = await Challenge.db.insertRow(
      session,
      Challenge(
        roomId: roomId,
        title: title.trim(),
        description: description.trim(),
        priority: priority,
        deadline: deadline?.toUtc(),
        createdByUserId: userId,
        createdByName: actor.displayName,
        status: ChallengeStatus.open,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'challenge_created',
      summary: 'New challenge: "${challenge.title}".',
      entityType: 'challenge',
      entityId: challenge.id.toString(),
    );
    await MeldoraHelpers.recordAudit(
      session,
      organizationId: room.organizationId,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      action: 'challenge_created',
      resourceType: 'challenge',
      resourceId: challenge.id.toString(),
      details: 'Created challenge "${challenge.title}".',
    );
    return challenge;
  }

  /// Step 2: Submit a collective idea.
  Future<Idea> submitIdea(
    Session session, {
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) =
        await MeldoraHelpers.requireRoomParticipant(session, roomId, userId);

    if (!room.allowParticipantIdeas && !actor.isHost) {
      throw MeldoraException(
        code: 'forbidden',
        message: 'Idea submission is currently disabled for participants.',
      );
    }

    final now = DateTime.now().toUtc();
    final idea = await Idea.db.insertRow(
      session,
      Idea(
        roomId: roomId,
        challengeId: challengeId,
        title: title.trim(),
        description: description.trim(),
        authorUserId: userId,
        authorName: actor.displayName,
        supportCount: 0,
        status: 'submitted',
        createdAt: now,
        updatedAt: now,
      ),
    );

    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'idea_submitted',
      summary: '${actor.displayName} submitted idea "${idea.title}".',
      entityType: 'idea',
      entityId: idea.id.toString(),
    );
    return idea;
  }

  /// Step 3a: Toggle endorsement/support for an idea (unique per user).
  Future<Idea> toggleIdeaSupport(Session session, int ideaId) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final idea = await Idea.db.findById(session, ideaId);
    if (idea == null) {
      throw MeldoraException(code: 'not_found', message: 'Idea not found.');
    }
    final (_, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      idea.roomId,
      userId,
    );

    final updated = await session.db.transaction((tx) async {
      final existing = await IdeaSupport.db.findFirstRow(
        session,
        where: (t) => t.ideaId.equals(ideaId) & t.userId.equals(userId),
        transaction: tx,
      );
      if (existing != null) {
        await IdeaSupport.db.deleteRow(session, existing, transaction: tx);
      } else {
        await IdeaSupport.db.insertRow(
          session,
          IdeaSupport(
            ideaId: ideaId,
            userId: userId,
            createdAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }
      final count = await IdeaSupport.db.count(
        session,
        where: (t) => t.ideaId.equals(ideaId),
        transaction: tx,
      );
      return Idea.db.updateRow(
        session,
        idea.copyWith(supportCount: count, updatedAt: DateTime.now().toUtc()),
        transaction: tx,
      );
    });

    await MeldoraHelpers.recordActivity(
      session,
      roomId: idea.roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'idea_supported',
      summary: '${actor.displayName} updated support on "${idea.title}".',
      entityType: 'idea',
      entityId: idea.id.toString(),
      payload: {'supportCount': updated.supportCount},
    );
    return updated;
  }

  /// Step 3b: Post a discussion message or host announcement.
  Future<DiscussionMessage> postMessage(
    Session session, {
    required int roomId,
    int? ideaId,
    required String content,
    bool isAnnouncement = false,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      roomId,
      userId,
      requireHostOrManager: isAnnouncement,
    );

    if (!room.allowParticipantComments && !actor.isHost) {
      throw MeldoraException(
        code: 'forbidden',
        message: 'Comments are currently disabled for participants.',
      );
    }
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'Message content cannot be empty.',
      );
    }

    final msg = await DiscussionMessage.db.insertRow(
      session,
      DiscussionMessage(
        roomId: roomId,
        ideaId: ideaId,
        authorUserId: userId,
        authorName: actor.displayName,
        content: trimmed,
        isAnnouncement: isAnnouncement,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: isAnnouncement ? 'announcement' : 'message_posted',
      summary: isAnnouncement
          ? 'Announcement: $trimmed'
          : '${actor.displayName} commented in discussion.',
      entityType: 'message',
      entityId: msg.id.toString(),
    );
    return msg;
  }

  /// Step 4a: Create a live voting session with options.
  Future<VotingSession> createVotingSession(
    Session session, {
    required int roomId,
    int? challengeId,
    required String title,
    required String description,
    VotingType votingType = VotingType.singleChoice,
    bool isAnonymous = false,
    required List<String> optionLabels,
    List<int?>? optionIdeaIds,
    DateTime? deadline,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      roomId,
      userId,
      requireHostOrManager: true,
    );

    final validLabels =
        optionLabels.map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
    if (validLabels.length < 2) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'A voting session requires at least 2 options.',
      );
    }

    final now = DateTime.now().toUtc();
    final voting = await session.db.transaction((tx) async {
      final created = await VotingSession.db.insertRow(
        session,
        VotingSession(
          roomId: roomId,
          challengeId: challengeId,
          title: title.trim(),
          description: description.trim(),
          votingType: votingType,
          isAnonymous: isAnonymous,
          status: VotingStatus.open,
          deadline: deadline?.toUtc(),
          createdByUserId: userId,
          createdAt: now,
        ),
        transaction: tx,
      );

      for (var i = 0; i < validLabels.length; i++) {
        final ideaId = optionIdeaIds != null && i < optionIdeaIds.length
            ? optionIdeaIds[i]
            : null;
        await VotingOption.db.insertRow(
          session,
          VotingOption(
            votingSessionId: created.id!,
            ideaId: ideaId,
            label: validLabels[i],
            voteCount: 0,
            displayOrder: i,
          ),
          transaction: tx,
        );
      }

      if (challengeId != null) {
        final ch = await Challenge.db.findById(
          session,
          challengeId,
          transaction: tx,
        );
        if (ch != null) {
          await Challenge.db.updateRow(
            session,
            ch.copyWith(status: ChallengeStatus.voting, updatedAt: now),
            transaction: tx,
          );
        }
      }
      return created;
    });

    final participants = await RoomParticipant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
    );
    for (final p in participants) {
      if (p.authUserId == userId) continue;
      await MeldoraHelpers.createNotification(
        session,
        recipientUserId: p.authUserId,
        organizationId: room.organizationId,
        roomId: roomId,
        type: NotificationType.votingOpened,
        title: 'Voting opened in ${room.name}',
        message: 'Cast your vote on "${voting.title}".',
      );
    }

    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'voting_opened',
      summary: 'Voting opened: "${voting.title}".',
      entityType: 'voting_session',
      entityId: voting.id.toString(),
    );
    return voting;
  }

  /// Step 4b: Cast authoritative backend-validated votes.
  Future<List<VotingOption>> castVote(
    Session session, {
    required int votingSessionId,
    required List<int> optionIds,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final voting = await VotingSession.db.findById(session, votingSessionId);
    if (voting == null) {
      throw MeldoraException(
        code: 'not_found',
        message: 'Voting session not found.',
      );
    }
    final (_, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      voting.roomId,
      userId,
    );

    if (voting.status != VotingStatus.open) {
      throw MeldoraException(
        code: 'voting_closed',
        message: 'This voting session is closed.',
      );
    }
    if (voting.deadline != null &&
        voting.deadline!.isBefore(DateTime.now().toUtc())) {
      throw MeldoraException(
        code: 'voting_expired',
        message: 'The voting deadline has passed.',
      );
    }

    final uniqueIds = optionIds.toSet();
    if (uniqueIds.isEmpty) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'Select at least one option to vote.',
      );
    }
    if (voting.votingType == VotingType.singleChoice && uniqueIds.length > 1) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'Only one option may be selected in single-choice voting.',
      );
    }

    final updatedOptions = await session.db.transaction((tx) async {
      final sessionOptions = await VotingOption.db.find(
        session,
        where: (t) => t.votingSessionId.equals(votingSessionId),
        orderBy: (t) => t.displayOrder,
        transaction: tx,
      );
      final validOptionIds = sessionOptions.map((o) => o.id!).toSet();
      if (!uniqueIds.every(validOptionIds.contains)) {
        throw MeldoraException(
          code: 'validation_error',
          message: 'One or more selected options do not belong to this poll.',
        );
      }

      // Remove previous votes by this user in this session so vote changes
      // remain atomic and strictly one valid ballot per participant.
      final existingVotes = await Vote.db.find(
        session,
        where: (t) =>
            t.votingSessionId.equals(votingSessionId) &
            t.voterUserId.equals(userId),
        transaction: tx,
      );
      for (final old in existingVotes) {
        await Vote.db.deleteRow(session, old, transaction: tx);
      }

      final now = DateTime.now().toUtc();
      for (final oid in uniqueIds) {
        await Vote.db.insertRow(
          session,
          Vote(
            votingSessionId: votingSessionId,
            optionId: oid,
            voterUserId: userId,
            voterName: voting.isAnonymous ? null : actor.displayName,
            createdAt: now,
          ),
          transaction: tx,
        );
      }

      final refreshed = <VotingOption>[];
      for (final opt in sessionOptions) {
        final count = await Vote.db.count(
          session,
          where: (t) =>
              t.votingSessionId.equals(votingSessionId) &
              t.optionId.equals(opt.id!),
          transaction: tx,
        );
        refreshed.add(
          await VotingOption.db.updateRow(
            session,
            opt.copyWith(voteCount: count),
            transaction: tx,
          ),
        );
      }
      return refreshed;
    });

    await MeldoraHelpers.recordActivity(
      session,
      roomId: voting.roomId,
      actorUserId: voting.isAnonymous ? null : userId,
      actorName: voting.isAnonymous ? 'Anonymous' : actor.displayName,
      eventType: 'vote_cast',
      summary: voting.isAnonymous
          ? 'An anonymous vote was recorded on "${voting.title}".'
          : '${actor.displayName} voted on "${voting.title}".',
      entityType: 'voting_session',
      entityId: votingSessionId.toString(),
    );
    return updatedOptions;
  }

  /// Step 4c: Close voting session (host/manager only).
  Future<VotingSession> closeVotingSession(
    Session session,
    int votingSessionId,
  ) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final voting = await VotingSession.db.findById(session, votingSessionId);
    if (voting == null) {
      throw MeldoraException(
        code: 'not_found',
        message: 'Voting session not found.',
      );
    }
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      voting.roomId,
      userId,
      requireHostOrManager: true,
    );

    final updated = await VotingSession.db.updateRow(
      session,
      voting.copyWith(
        status: VotingStatus.closed,
        closedAt: DateTime.now().toUtc(),
      ),
    );

    final participants = await RoomParticipant.db.find(
      session,
      where: (t) => t.roomId.equals(voting.roomId),
    );
    for (final p in participants) {
      if (p.authUserId == userId) continue;
      await MeldoraHelpers.createNotification(
        session,
        recipientUserId: p.authUserId,
        organizationId: room.organizationId,
        roomId: room.id,
        type: NotificationType.votingClosed,
        title: 'Voting closed: ${voting.title}',
        message: 'Results are ready in ${room.name}.',
      );
    }

    await MeldoraHelpers.recordActivity(
      session,
      roomId: voting.roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'voting_closed',
      summary: 'Voting closed: "${voting.title}".',
      entityType: 'voting_session',
      entityId: votingSessionId.toString(),
    );
    return updated;
  }

  /// Step 5: Record an authoritative decision (host/manager only).
  Future<Decision> recordDecision(
    Session session, {
    required int roomId,
    int? challengeId,
    int? votingSessionId,
    int? winningIdeaId,
    required String title,
    required String summary,
    required DecisionStatus status,
    String? rationale,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      roomId,
      userId,
      requireHostOrManager: true,
    );

    int totalVotes = 0;
    if (votingSessionId != null) {
      totalVotes = await Vote.db.count(
        session,
        where: (t) => t.votingSessionId.equals(votingSessionId),
      );
    }

    final now = DateTime.now().toUtc();
    final decision = await Decision.db.insertRow(
      session,
      Decision(
        roomId: roomId,
        challengeId: challengeId,
        votingSessionId: votingSessionId,
        winningIdeaId: winningIdeaId,
        title: title.trim(),
        summary: summary.trim(),
        status: status,
        decidedByUserId: userId,
        decidedByName: actor.displayName,
        rationale: rationale?.trim(),
        totalVotesSnapshot: totalVotes,
        createdAt: now,
        decidedAt: status == DecisionStatus.pending ? null : now,
      ),
    );

    if (challengeId != null && status == DecisionStatus.approved) {
      final challenge = await Challenge.db.findById(session, challengeId);
      if (challenge != null) {
        await Challenge.db.updateRow(
          session,
          challenge.copyWith(status: ChallengeStatus.decided, updatedAt: now),
        );
      }
    }

    if (status == DecisionStatus.approved) {
      final participants = await RoomParticipant.db.find(
        session,
        where: (t) => t.roomId.equals(roomId),
      );
      for (final p in participants) {
        if (p.authUserId == userId) continue;
        await MeldoraHelpers.createNotification(
          session,
          recipientUserId: p.authUserId,
          organizationId: room.organizationId,
          roomId: roomId,
          type: NotificationType.decisionApproved,
          title: 'Decision approved in ${room.name}',
          message: decision.title,
        );
      }
    }

    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'decision_recorded',
      summary: 'Decision "${decision.title}" marked ${status.name}.',
      entityType: 'decision',
      entityId: decision.id.toString(),
    );
    await MeldoraHelpers.recordAudit(
      session,
      organizationId: room.organizationId,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      action: 'decision_${status.name}',
      resourceType: 'decision',
      resourceId: decision.id.toString(),
      details: 'Decision "${decision.title}" (${decision.totalVotesSnapshot} votes).',
    );
    return decision;
  }

  /// Step 8: Returns the DB-computed Decision-to-Action outcome summary.
  Future<OutcomeSummary> getOutcomeSummary(Session session, int roomId) async {
    final userId = MeldoraHelpers.requireUserId(session);
    await MeldoraHelpers.requireRoomParticipant(session, roomId, userId);

    final challenge = await Challenge.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final ideasCount = await Idea.db.count(
      session,
      where: (t) => t.roomId.equals(roomId),
    );
    final sessions = await VotingSession.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
    );
    int totalVotes = 0;
    String? winningLabel;
    if (sessions.isNotEmpty) {
      final sessionIds = sessions.map((s) => s.id!).toSet();
      totalVotes = await Vote.db.count(
        session,
        where: (t) => t.votingSessionId.inSet(sessionIds),
      );
      final opts = await VotingOption.db.find(
        session,
        where: (t) => t.votingSessionId.equals(sessions.first.id!),
        orderBy: (t) => t.voteCount.desc(),
        limit: 1,
      );
      if (opts.isNotEmpty) winningLabel = opts.first.label;
    }

    final decision = await Decision.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final tasks = await ActionTask.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final inProgress =
        tasks.where((t) => t.status == TaskStatus.inProgress).length;
    final blocked = tasks.where((t) => t.status == TaskStatus.blocked).length;
    final completed =
        tasks.where((t) => t.status == TaskStatus.completed).length;
    final remaining =
        tasks.where((t) => t.status != TaskStatus.completed).toList();
    final completionPct = tasks.isEmpty ? 0.0 : completed / tasks.length * 100;

    return OutcomeSummary(
      roomId: roomId,
      challenge: challenge,
      ideasCount: ideasCount,
      totalVotes: totalVotes,
      winningLabel: winningLabel,
      decision: decision,
      tasksCreated: tasks.length,
      tasksInProgress: inProgress,
      tasksBlocked: blocked,
      tasksCompleted: completed,
      completionPercent: double.parse(completionPct.toStringAsFixed(1)),
      remainingTasks: remaining,
    );
  }

  /// Triggers a synchronized Collective Moment across all connected room clients.
  Future<CollectiveMoment> triggerCollectiveMoment(
    Session session, {
    required int roomId,
    required CollectiveMomentType type,
    required String title,
    required String message,
    int durationSeconds = 10,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      roomId,
      userId,
      requireHostOrManager: true,
    );

    final clamped = durationSeconds.clamp(3, 300);
    final now = DateTime.now().toUtc();
    final endsAt = now.add(Duration(seconds: clamped));
    final moment = CollectiveMoment(
      roomId: roomId,
      type: type,
      title: title.trim(),
      message: message.trim(),
      durationSeconds: clamped,
      startsAt: now,
      endsAt: endsAt,
      triggeredByName: actor.displayName,
      isActive: true,
    );

    final payload = {
      'type': type.name,
      'title': moment.title,
      'message': moment.message,
      'durationSeconds': clamped,
      'startsAt': now.toIso8601String(),
      'endsAt': endsAt.toIso8601String(),
      'triggeredByName': actor.displayName,
    };

    await Room.db.updateRow(
      session,
      room.copyWith(activeMomentJson: jsonEncode(payload), updatedAt: now),
    );
    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'collective_moment',
      summary: 'Collective Moment: ${moment.title}',
      entityType: 'moment',
      payload: payload,
    );
    return moment;
  }

  /// Clears the currently active Collective Moment from a room.
  Future<void> clearCollectiveMoment(Session session, int roomId) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final (room, actor) = await MeldoraHelpers.requireRoomParticipant(
      session,
      roomId,
      userId,
      requireHostOrManager: true,
    );
    await Room.db.updateRow(
      session,
      room.copyWith(activeMomentJson: null, updatedAt: DateTime.now().toUtc()),
    );
    await MeldoraHelpers.recordActivity(
      session,
      roomId: roomId,
      actorUserId: userId,
      actorName: actor.displayName,
      eventType: 'collective_moment_cleared',
      summary: '${actor.displayName} ended the collective moment.',
    );
  }
}
