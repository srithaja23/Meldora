BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "action_task" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "organizationId" bigint NOT NULL,
    "decisionId" bigint,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "assigneeUserId" uuid,
    "assigneeName" text,
    "createdByUserId" uuid NOT NULL,
    "priority" text NOT NULL DEFAULT 'medium'::text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "deadline" timestamp without time zone,
    "progressPercent" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "action_task_room_idx" ON "action_task" USING btree ("roomId", "status");
CREATE INDEX "action_task_assignee_idx" ON "action_task" USING btree ("assigneeUserId", "status");
CREATE INDEX "action_task_org_idx" ON "action_task" USING btree ("organizationId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "audit_log" (
    "id" bigserial PRIMARY KEY,
    "organizationId" bigint,
    "roomId" bigint,
    "actorUserId" uuid,
    "actorName" text NOT NULL,
    "action" text NOT NULL,
    "resourceType" text NOT NULL,
    "resourceId" text,
    "details" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "audit_log_org_idx" ON "audit_log" USING btree ("organizationId", "createdAt");
CREATE INDEX "audit_log_room_idx" ON "audit_log" USING btree ("roomId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "challenge" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "priority" text NOT NULL DEFAULT 'medium'::text,
    "deadline" timestamp without time zone,
    "createdByUserId" uuid NOT NULL,
    "createdByName" text NOT NULL,
    "status" text NOT NULL DEFAULT 'open'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "challenge_room_idx" ON "challenge" USING btree ("roomId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "decision" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "challengeId" bigint,
    "votingSessionId" bigint,
    "winningIdeaId" bigint,
    "title" text NOT NULL,
    "summary" text NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "decidedByUserId" uuid,
    "decidedByName" text,
    "rationale" text,
    "totalVotesSnapshot" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "decidedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "decision_room_idx" ON "decision" USING btree ("roomId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "department" (
    "id" bigserial PRIMARY KEY,
    "organizationId" bigint NOT NULL,
    "name" text NOT NULL,
    "description" text,
    "headUserId" uuid,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "department_org_name_unique_idx" ON "department" USING btree ("organizationId", "name");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "discussion_message" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "ideaId" bigint,
    "authorUserId" uuid NOT NULL,
    "authorName" text NOT NULL,
    "content" text NOT NULL,
    "isAnnouncement" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "discussion_room_idx" ON "discussion_message" USING btree ("roomId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "idea" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "challengeId" bigint,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "authorUserId" uuid NOT NULL,
    "authorName" text NOT NULL,
    "supportCount" bigint NOT NULL DEFAULT 0,
    "status" text NOT NULL DEFAULT 'submitted'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "idea_room_idx" ON "idea" USING btree ("roomId", "challengeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "idea_support" (
    "id" bigserial PRIMARY KEY,
    "ideaId" bigint NOT NULL,
    "userId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "idea_support_unique_idx" ON "idea_support" USING btree ("ideaId", "userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "meldora_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "email" text NOT NULL,
    "avatarUrl" text,
    "activeOrganizationId" bigint,
    "departmentId" bigint,
    "designation" text NOT NULL DEFAULT 'Member'::text,
    "defaultRole" text NOT NULL DEFAULT 'employee'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "meldora_profile_auth_user_unique_idx" ON "meldora_profile" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "notification_item" (
    "id" bigserial PRIMARY KEY,
    "recipientUserId" uuid NOT NULL,
    "organizationId" bigint,
    "roomId" bigint,
    "type" text NOT NULL,
    "title" text NOT NULL,
    "message" text NOT NULL,
    "isRead" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "notification_recipient_idx" ON "notification_item" USING btree ("recipientUserId", "isRead", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "organization" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "slug" text NOT NULL,
    "description" text,
    "industry" text,
    "logoUrl" text,
    "createdByUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "organization_slug_unique_idx" ON "organization" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "organization_invitation" (
    "id" bigserial PRIMARY KEY,
    "organizationId" bigint NOT NULL,
    "departmentId" bigint,
    "email" text NOT NULL,
    "role" text NOT NULL DEFAULT 'employee'::text,
    "inviteCode" text NOT NULL,
    "invitedByUserId" uuid NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "org_invite_code_unique_idx" ON "organization_invitation" USING btree ("inviteCode");
CREATE INDEX "org_invite_org_email_idx" ON "organization_invitation" USING btree ("organizationId", "email");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "organization_member" (
    "id" bigserial PRIMARY KEY,
    "organizationId" bigint NOT NULL,
    "departmentId" bigint,
    "authUserId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "email" text NOT NULL,
    "designation" text NOT NULL DEFAULT 'Member'::text,
    "role" text NOT NULL DEFAULT 'employee'::text,
    "isActive" boolean NOT NULL DEFAULT true,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "org_member_unique_idx" ON "organization_member" USING btree ("organizationId", "authUserId");
CREATE INDEX "org_member_user_idx" ON "organization_member" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room" (
    "id" bigserial PRIMARY KEY,
    "organizationId" bigint NOT NULL,
    "departmentId" bigint,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "category" text NOT NULL,
    "roomCode" text NOT NULL,
    "hostUserId" uuid NOT NULL,
    "hostName" text NOT NULL,
    "capacity" bigint NOT NULL DEFAULT 50,
    "visibility" text NOT NULL DEFAULT 'organization'::text,
    "allowGuestJoin" boolean NOT NULL DEFAULT false,
    "allowParticipantIdeas" boolean NOT NULL DEFAULT true,
    "allowParticipantComments" boolean NOT NULL DEFAULT true,
    "status" text NOT NULL DEFAULT 'active'::text,
    "expiresAt" timestamp without time zone,
    "activeMomentJson" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "room_code_unique_idx" ON "room" USING btree ("roomCode");
CREATE INDEX "room_org_status_idx" ON "room" USING btree ("organizationId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room_activity" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "actorUserId" uuid,
    "actorName" text NOT NULL,
    "eventType" text NOT NULL,
    "summary" text NOT NULL,
    "entityType" text,
    "entityId" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "room_activity_room_idx" ON "room_activity" USING btree ("roomId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room_participant" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "authUserId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "email" text NOT NULL,
    "role" text NOT NULL DEFAULT 'employee'::text,
    "isHost" boolean NOT NULL DEFAULT false,
    "isOnline" boolean NOT NULL DEFAULT true,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastSeenAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "room_participant_unique_idx" ON "room_participant" USING btree ("roomId", "authUserId");
CREATE INDEX "room_participant_user_idx" ON "room_participant" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "task_comment" (
    "id" bigserial PRIMARY KEY,
    "taskId" bigint NOT NULL,
    "authorUserId" uuid NOT NULL,
    "authorName" text NOT NULL,
    "content" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "task_comment_task_idx" ON "task_comment" USING btree ("taskId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "vote" (
    "id" bigserial PRIMARY KEY,
    "votingSessionId" bigint NOT NULL,
    "optionId" bigint NOT NULL,
    "voterUserId" uuid NOT NULL,
    "voterName" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "vote_unique_choice_idx" ON "vote" USING btree ("votingSessionId", "voterUserId", "optionId");
CREATE INDEX "vote_session_voter_idx" ON "vote" USING btree ("votingSessionId", "voterUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "voting_option" (
    "id" bigserial PRIMARY KEY,
    "votingSessionId" bigint NOT NULL,
    "ideaId" bigint,
    "label" text NOT NULL,
    "description" text,
    "voteCount" bigint NOT NULL DEFAULT 0,
    "displayOrder" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "voting_option_session_idx" ON "voting_option" USING btree ("votingSessionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "voting_session" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "challengeId" bigint,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "votingType" text NOT NULL DEFAULT 'singleChoice'::text,
    "isAnonymous" boolean NOT NULL DEFAULT false,
    "status" text NOT NULL DEFAULT 'open'::text,
    "deadline" timestamp without time zone,
    "createdByUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "closedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "voting_session_room_idx" ON "voting_session" USING btree ("roomId", "status");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "action_task"
    ADD CONSTRAINT "action_task_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "action_task"
    ADD CONSTRAINT "action_task_fk_1"
    FOREIGN KEY("organizationId")
    REFERENCES "organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "action_task"
    ADD CONSTRAINT "action_task_fk_2"
    FOREIGN KEY("decisionId")
    REFERENCES "decision"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "audit_log"
    ADD CONSTRAINT "audit_log_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "audit_log"
    ADD CONSTRAINT "audit_log_fk_1"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "challenge"
    ADD CONSTRAINT "challenge_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "decision"
    ADD CONSTRAINT "decision_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "decision"
    ADD CONSTRAINT "decision_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "challenge"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "decision"
    ADD CONSTRAINT "decision_fk_2"
    FOREIGN KEY("votingSessionId")
    REFERENCES "voting_session"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "decision"
    ADD CONSTRAINT "decision_fk_3"
    FOREIGN KEY("winningIdeaId")
    REFERENCES "idea"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "department"
    ADD CONSTRAINT "department_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "discussion_message"
    ADD CONSTRAINT "discussion_message_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "discussion_message"
    ADD CONSTRAINT "discussion_message_fk_1"
    FOREIGN KEY("ideaId")
    REFERENCES "idea"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "idea"
    ADD CONSTRAINT "idea_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "idea"
    ADD CONSTRAINT "idea_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "challenge"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "idea_support"
    ADD CONSTRAINT "idea_support_fk_0"
    FOREIGN KEY("ideaId")
    REFERENCES "idea"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "meldora_profile"
    ADD CONSTRAINT "meldora_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "meldora_profile"
    ADD CONSTRAINT "meldora_profile_fk_1"
    FOREIGN KEY("activeOrganizationId")
    REFERENCES "organization"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "meldora_profile"
    ADD CONSTRAINT "meldora_profile_fk_2"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "notification_item"
    ADD CONSTRAINT "notification_item_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "notification_item"
    ADD CONSTRAINT "notification_item_fk_1"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "organization_invitation"
    ADD CONSTRAINT "organization_invitation_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "organization_invitation"
    ADD CONSTRAINT "organization_invitation_fk_1"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "organization_member"
    ADD CONSTRAINT "organization_member_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "organization_member"
    ADD CONSTRAINT "organization_member_fk_1"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "room"
    ADD CONSTRAINT "room_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "room"
    ADD CONSTRAINT "room_fk_1"
    FOREIGN KEY("departmentId")
    REFERENCES "department"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "room_activity"
    ADD CONSTRAINT "room_activity_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "room_participant"
    ADD CONSTRAINT "room_participant_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "task_comment"
    ADD CONSTRAINT "task_comment_fk_0"
    FOREIGN KEY("taskId")
    REFERENCES "action_task"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "vote"
    ADD CONSTRAINT "vote_fk_0"
    FOREIGN KEY("votingSessionId")
    REFERENCES "voting_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "vote"
    ADD CONSTRAINT "vote_fk_1"
    FOREIGN KEY("optionId")
    REFERENCES "voting_option"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "voting_option"
    ADD CONSTRAINT "voting_option_fk_0"
    FOREIGN KEY("votingSessionId")
    REFERENCES "voting_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "voting_option"
    ADD CONSTRAINT "voting_option_fk_1"
    FOREIGN KEY("ideaId")
    REFERENCES "idea"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "voting_session"
    ADD CONSTRAINT "voting_session_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "voting_session"
    ADD CONSTRAINT "voting_session_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "challenge"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR meldora
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('meldora', '20261219125510025-meldora-initial-schema', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219125510025-meldora-initial-schema', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
