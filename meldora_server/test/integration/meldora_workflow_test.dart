import 'package:meldora_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given MELDORA full Collective Action Engine workflow',
    (sessionBuilder, endpoints) {
      late UuidValue managerId;
      late UuidValue employee1Id;
      late UuidValue employee2Id;
      late UuidValue outsiderId;

      late TestSessionBuilder manager;
      late TestSessionBuilder emp1;
      late TestSessionBuilder emp2;
      late TestSessionBuilder outsider;

      setUp(() async {
        final session = sessionBuilder.build();
        final mUser = await AuthUser.db.insertRow(
          session,
          AuthUser(createdAt: DateTime.now().toUtc(), scopeNames: {}),
        );
        final e1User = await AuthUser.db.insertRow(
          session,
          AuthUser(createdAt: DateTime.now().toUtc(), scopeNames: {}),
        );
        final e2User = await AuthUser.db.insertRow(
          session,
          AuthUser(createdAt: DateTime.now().toUtc(), scopeNames: {}),
        );
        final outUser = await AuthUser.db.insertRow(
          session,
          AuthUser(createdAt: DateTime.now().toUtc(), scopeNames: {}),
        );

        managerId = mUser.id!;
        employee1Id = e1User.id!;
        employee2Id = e2User.id!;
        outsiderId = outUser.id!;

        manager = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            managerId.toString(),
            {},
          ),
        );
        emp1 = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            employee1Id.toString(),
            {},
          ),
        );
        emp2 = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            employee2Id.toString(),
            {},
          ),
        );
        outsider = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            outsiderId.toString(),
            {},
          ),
        );

        await MeldoraProfile.db.insert(session, [
          MeldoraProfile(
            authUserId: managerId,
            displayName: 'Priya Manager',
            email: 'priya@cmrtc.edu',
            designation: 'Engineering Manager',
            defaultRole: OrgRole.administrator,
          ),
          MeldoraProfile(
            authUserId: employee1Id,
            displayName: 'Arjun Dev',
            email: 'arjun@cmrtc.edu',
            designation: 'Software Engineer',
            defaultRole: OrgRole.employee,
          ),
          MeldoraProfile(
            authUserId: employee2Id,
            displayName: 'Neha UX',
            email: 'neha@cmrtc.edu',
            designation: 'Product Designer',
            defaultRole: OrgRole.employee,
          ),
          MeldoraProfile(
            authUserId: outsiderId,
            displayName: 'External User',
            email: 'ext@other.org',
            designation: 'Visitor',
            defaultRole: OrgRole.guest,
          ),
        ]);
      });

      test('rejects unauthenticated access to protected endpoints', () async {
        final unauthed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );
        await expectLater(
          endpoints.profile.getMyProfile(unauthed),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      });

      test(
        'enforces org isolation, room join, ideas, voting, decision, tasks, and analytics',
        () async {
          // 1. Create Organization & Department
          final org = await endpoints.organization.createOrganization(
            manager,
            name: 'Yugmora Enterprise',
            description: 'Hackathon Demo Org',
            industry: 'Technology',
          );
          final dept = await endpoints.organization.createDepartment(
            manager,
            organizationId: org.id!,
            name: 'Product Innovation',
          );
          expect(dept.organizationId, org.id);

          // 2. Outsider cannot read private organization
          await expectLater(
            endpoints.organization.getOrganizationOverview(outsider, org.id!),
            throwsA(isA<MeldoraException>()),
          );

          // 3. Invite & accept employee 1 and employee 2
          final inv1 = await endpoints.organization.createInvitation(
            manager,
            organizationId: org.id!,
            departmentId: dept.id,
            email: 'arjun@cmrtc.edu',
            role: OrgRole.employee,
          );
          final inv2 = await endpoints.organization.createInvitation(
            manager,
            organizationId: org.id!,
            departmentId: dept.id,
            email: 'neha@cmrtc.edu',
            role: OrgRole.employee,
          );
          await endpoints.organization.acceptInvitation(emp1, inv1.inviteCode);
          await endpoints.organization.acceptInvitation(emp2, inv2.inviteCode);

          // 4. Manager creates a Decision Room
          final room = await endpoints.room.createRoom(
            manager,
            organizationId: org.id!,
            departmentId: dept.id,
            name: 'Q1 Launch Strategy',
            description: 'Decide on priority enterprise launch initiative',
            category: RoomCategory.decisionRoom,
            capacity: 3,
            visibility: RoomVisibility.organization,
            allowGuestJoin: false,
            allowParticipantIdeas: true,
            allowParticipantComments: true,
          );
          expect(room.roomCode, startsWith('MLD-'));

          // 5. Outsider denied; employees join cleanly
          await expectLater(
            endpoints.room.joinRoom(outsider, room.roomCode),
            throwsA(isA<MeldoraException>()),
          );
          final snap1 = await endpoints.room.joinRoom(emp1, room.roomCode);
          expect(snap1.participants.length, 2);

          final snap2 = await endpoints.room.joinRoom(emp2, room.roomCode);
          expect(snap2.participants.length, 3);

          // Re-joining same user does not create duplicates or hit capacity
          final rejoin = await endpoints.room.joinRoom(emp1, room.roomCode);
          expect(rejoin.participants.length, 3);

          // 6. Challenge & Ideas
          final challenge = await endpoints.collaboration.createChallenge(
            manager,
            roomId: room.id!,
            title: 'Reduce onboarding time by 50%',
            description: 'Collect actionable proposals from engineering & UX.',
            priority: PriorityLevel.high,
          );

          final idea1 = await endpoints.collaboration.submitIdea(
            emp1,
            roomId: room.id!,
            challengeId: challenge.id,
            title: 'Interactive Guided Setup',
            description: 'Step-by-step workspace wizard with templates.',
          );
          final idea2 = await endpoints.collaboration.submitIdea(
            emp2,
            roomId: room.id!,
            challengeId: challenge.id,
            title: 'One-Click SSO Provisioning',
            description: 'Pre-configure departments from identity provider.',
          );

          final supported = await endpoints.collaboration.toggleIdeaSupport(
            emp2,
            idea1.id!,
          );
          expect(supported.supportCount, 1);

          // Toggle off works
          final unsupported = await endpoints.collaboration.toggleIdeaSupport(
            emp2,
            idea1.id!,
          );
          expect(unsupported.supportCount, 0);

          // Discussion message
          final msg = await endpoints.collaboration.postMessage(
            emp1,
            roomId: room.id!,
            ideaId: idea1.id,
            content: 'Templates can cut setup time dramatically.',
            isAnnouncement: false,
          );
          expect(msg.content, contains('Templates'));

          // 7. Voting (single choice, backend authoritative)
          final poll = await endpoints.collaboration.createVotingSession(
            manager,
            roomId: room.id!,
            challengeId: challenge.id,
            title: 'Choose primary Q1 initiative',
            description: 'Select one option to move into execution.',
            votingType: VotingType.singleChoice,
            isAnonymous: false,
            optionLabels: [idea1.title, idea2.title],
            optionIdeaIds: [idea1.id, idea2.id],
          );

          final preVoteSnap =
              await endpoints.room.getRoomSnapshot(manager, room.id!);
          final opts = preVoteSnap.votingOptions
              .where((o) => o.votingSessionId == poll.id)
              .toList();
          expect(opts.length, 2);

          // Reject multiple selections on single-choice poll
          await expectLater(
            endpoints.collaboration.castVote(
              emp1,
              votingSessionId: poll.id!,
              optionIds: [opts[0].id!, opts[1].id!],
            ),
            throwsA(isA<MeldoraException>()),
          );

          await endpoints.collaboration.castVote(
            emp1,
            votingSessionId: poll.id!,
            optionIds: [opts[0].id!],
          );
          final afterVote = await endpoints.collaboration.castVote(
            emp2,
            votingSessionId: poll.id!,
            optionIds: [opts[0].id!],
          );
          expect(afterVote.firstWhere((o) => o.id == opts[0].id).voteCount, 2);

          // Employee cannot close voting (host/manager only)
          await expectLater(
            endpoints.collaboration.closeVotingSession(emp1, poll.id!),
            throwsA(isA<MeldoraException>()),
          );
          await endpoints.collaboration.closeVotingSession(manager, poll.id!);

          // 8. Decision & Task generation
          final decision = await endpoints.collaboration.recordDecision(
            manager,
            roomId: room.id!,
            challengeId: challenge.id,
            votingSessionId: poll.id,
            winningIdeaId: idea1.id,
            title: 'Build Interactive Guided Setup',
            summary: 'Unanimously selected by the team (2/2 votes).',
            status: DecisionStatus.approved,
            rationale: 'Highest immediate impact on onboarding time.',
          );
          expect(decision.totalVotesSnapshot, 2);

          final task = await endpoints.task.createTask(
            manager,
            roomId: room.id!,
            decisionId: decision.id,
            title: 'Implement template wizard',
            description: 'Build Flutter wizard & Serverpod seed templates.',
            assigneeUserId: employee1Id,
            priority: PriorityLevel.high,
          );

          final updatedTask = await endpoints.task.updateTaskStatus(
            emp1,
            taskId: task.id!,
            status: TaskStatus.completed,
          );
          expect(updatedTask.progressPercent, 100);

          // 9. Outcome Summary & Analytics reflect real persisted DB data
          final outcome =
              await endpoints.collaboration.getOutcomeSummary(manager, room.id!);
          expect(outcome.ideasCount, 2);
          expect(outcome.totalVotes, 2);
          expect(outcome.tasksCreated, 1);
          expect(outcome.tasksCompleted, 1);
          expect(outcome.completionPercent, 100.0);

          final dashboard = await endpoints.profile.getDashboardSummary(manager);
          expect(dashboard.activeOrganization?.id, org.id);
          expect(dashboard.analytics.ideasSubmitted, 2);
          expect(dashboard.analytics.decisionsApproved, 1);
          expect(dashboard.analytics.tasksCompleted, 1);

          final notifications =
              await endpoints.analytics.listNotifications(
                emp1,
                unreadOnly: false,
              );
          expect(notifications, isNotEmpty);

          final audits = await endpoints.analytics.listAuditLogs(
            manager,
            roomId: room.id,
            limit: 50,
          );
          expect(audits, isNotEmpty);
        },
      );
    },
  );
}
