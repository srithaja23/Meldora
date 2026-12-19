import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/meldora_helpers.dart';

/// Multi-tenant organization, department, membership, and invitation management.
class OrganizationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates a new organization and makes the creator its administrator.
  Future<Organization> createOrganization(
    Session session, {
    required String name,
    String? description,
    String? industry,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final profile = await MeldoraHelpers.ensureProfile(session);
    final trimmedName = name.trim();
    if (trimmedName.length < 2) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'Organization name must be at least 2 characters.',
      );
    }

    final slugBase = MeldoraHelpers.slugify(trimmedName);
    final slug = '$slugBase-${MeldoraHelpers.generateCode(prefix: '', length: 4).toLowerCase()}';
    final now = DateTime.now().toUtc();

    return session.db.transaction((tx) async {
      final org = await Organization.db.insertRow(
        session,
        Organization(
          name: trimmedName,
          slug: slug,
          description: description?.trim(),
          industry: industry?.trim(),
          createdByUserId: userId,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      final generalDept = await Department.db.insertRow(
        session,
        Department(
          organizationId: org.id!,
          name: 'General',
          description: 'Default organization department',
          headUserId: userId,
          createdAt: now,
        ),
        transaction: tx,
      );

      await OrganizationMember.db.insertRow(
        session,
        OrganizationMember(
          organizationId: org.id!,
          departmentId: generalDept.id,
          authUserId: userId,
          displayName: profile.displayName,
          email: profile.email,
          designation: profile.designation == 'Member'
              ? 'Administrator'
              : profile.designation,
          role: OrgRole.administrator,
          isActive: true,
          joinedAt: now,
        ),
        transaction: tx,
      );

      await MeldoraProfile.db.updateRow(
        session,
        profile.copyWith(
          activeOrganizationId: org.id,
          departmentId: generalDept.id,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await AuditLog.db.insertRow(
        session,
        AuditLog(
          organizationId: org.id,
          actorUserId: userId,
          actorName: profile.displayName,
          action: 'organization_created',
          resourceType: 'organization',
          resourceId: org.id.toString(),
          details: 'Created organization "${org.name}".',
          createdAt: now,
        ),
        transaction: tx,
      );

      return org;
    });
  }

  /// Lists all organizations the signed-in user belongs to.
  Future<List<Organization>> listMyOrganizations(Session session) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final orgIds = await MeldoraHelpers.getUserOrganizationIds(session, userId);
    if (orgIds.isEmpty) return [];
    return Organization.db.find(
      session,
      where: (t) => t.id.inSet(orgIds),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Returns full organization details (enforces organization membership).
  Future<OrganizationOverview> getOrganizationOverview(
    Session session,
    int organizationId,
  ) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final membership = await MeldoraHelpers.requireOrgMember(
      session,
      organizationId,
      userId,
    );

    final org = await Organization.db.findById(session, organizationId);
    if (org == null) {
      throw MeldoraException(
        code: 'not_found',
        message: 'Organization not found.',
      );
    }

    final departments = await Department.db.find(
      session,
      where: (t) => t.organizationId.equals(organizationId),
      orderBy: (t) => t.name,
    );
    final members = await OrganizationMember.db.find(
      session,
      where: (t) =>
          t.organizationId.equals(organizationId) & t.isActive.equals(true),
      orderBy: (t) => t.displayName,
    );
    final invitations = await OrganizationInvitation.db.find(
      session,
      where: (t) =>
          t.organizationId.equals(organizationId) & t.status.equals('pending'),
      orderBy: (t) => t.createdAt.desc(),
    );
    final roomCount = await Room.db.count(
      session,
      where: (t) => t.organizationId.equals(organizationId),
    );
    final activeTaskCount = await ActionTask.db.count(
      session,
      where: (t) =>
          t.organizationId.equals(organizationId) &
          t.status.notEquals(TaskStatus.completed),
    );

    return OrganizationOverview(
      organization: org,
      departments: departments,
      members: members,
      invitations: invitations,
      myRole: membership.role,
      roomCount: roomCount,
      activeTaskCount: activeTaskCount,
    );
  }

  /// Creates a department (Administrator or Manager only).
  Future<Department> createDepartment(
    Session session, {
    required int organizationId,
    required String name,
    String? description,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final member = await MeldoraHelpers.requireOrgMember(
      session,
      organizationId,
      userId,
      allowedRoles: {OrgRole.administrator, OrgRole.manager},
    );

    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'Department name is required.',
      );
    }

    final dept = await Department.db.insertRow(
      session,
      Department(
        organizationId: organizationId,
        name: trimmed,
        description: description?.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await MeldoraHelpers.recordAudit(
      session,
      organizationId: organizationId,
      actorUserId: userId,
      actorName: member.displayName,
      action: 'department_created',
      resourceType: 'department',
      resourceId: dept.id.toString(),
      details: 'Created department "${dept.name}".',
    );
    return dept;
  }

  /// Creates an invitation with a unique secure invite code.
  Future<OrganizationInvitation> createInvitation(
    Session session, {
    required int organizationId,
    int? departmentId,
    required String email,
    required OrgRole role,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final member = await MeldoraHelpers.requireOrgMember(
      session,
      organizationId,
      userId,
      allowedRoles: {OrgRole.administrator, OrgRole.manager},
    );

    final normalizedEmail = email.trim().toLowerCase();
    if (!normalizedEmail.contains('@')) {
      throw MeldoraException(
        code: 'validation_error',
        message: 'Enter a valid email address.',
      );
    }

    final now = DateTime.now().toUtc();
    final invitation = await OrganizationInvitation.db.insertRow(
      session,
      OrganizationInvitation(
        organizationId: organizationId,
        departmentId: departmentId,
        email: normalizedEmail,
        role: role,
        inviteCode: MeldoraHelpers.generateCode(prefix: 'INV', length: 6),
        invitedByUserId: userId,
        status: 'pending',
        expiresAt: now.add(const Duration(days: 7)),
        createdAt: now,
      ),
    );

    await MeldoraHelpers.recordAudit(
      session,
      organizationId: organizationId,
      actorUserId: userId,
      actorName: member.displayName,
      action: 'invitation_created',
      resourceType: 'organization_invitation',
      resourceId: invitation.id.toString(),
      details: 'Invited $normalizedEmail as ${role.name}.',
    );

    return invitation;
  }

  /// Accepts an organization invitation using its invite code.
  Future<OrganizationMember> acceptInvitation(
    Session session,
    String inviteCode,
  ) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final profile = await MeldoraHelpers.ensureProfile(session);
    final normalized = inviteCode.trim().toUpperCase();

    final invitation = await OrganizationInvitation.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(normalized),
    );
    if (invitation == null) {
      throw MeldoraException(
        code: 'not_found',
        message: 'Invalid invitation code.',
      );
    }
    if (invitation.status != 'pending') {
      throw MeldoraException(
        code: 'invitation_used',
        message: 'This invitation has already been used.',
      );
    }
    if (invitation.expiresAt.isBefore(DateTime.now().toUtc())) {
      throw MeldoraException(
        code: 'invitation_expired',
        message: 'This invitation has expired.',
      );
    }

    final existing = await OrganizationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.organizationId.equals(invitation.organizationId) &
          t.authUserId.equals(userId),
    );
    if (existing != null) {
      return existing;
    }

    final now = DateTime.now().toUtc();
    return session.db.transaction((tx) async {
      final member = await OrganizationMember.db.insertRow(
        session,
        OrganizationMember(
          organizationId: invitation.organizationId,
          departmentId: invitation.departmentId,
          authUserId: userId,
          displayName: profile.displayName,
          email: profile.email,
          designation: profile.designation,
          role: invitation.role,
          isActive: true,
          joinedAt: now,
        ),
        transaction: tx,
      );

      await OrganizationInvitation.db.updateRow(
        session,
        invitation.copyWith(status: 'accepted'),
        transaction: tx,
      );

      await MeldoraProfile.db.updateRow(
        session,
        profile.copyWith(
          activeOrganizationId: invitation.organizationId,
          departmentId: invitation.departmentId ?? profile.departmentId,
          updatedAt: now,
        ),
        transaction: tx,
      );

      return member;
    });
  }

  /// Updates a member's organization role (Administrator only).
  Future<OrganizationMember> updateMemberRole(
    Session session, {
    required int organizationId,
    required UuidValue memberUserId,
    required OrgRole role,
  }) async {
    final userId = MeldoraHelpers.requireUserId(session);
    final actor = await MeldoraHelpers.requireOrgMember(
      session,
      organizationId,
      userId,
      allowedRoles: {OrgRole.administrator},
    );

    final target = await OrganizationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.organizationId.equals(organizationId) &
          t.authUserId.equals(memberUserId),
    );
    if (target == null) {
      throw MeldoraException(
        code: 'not_found',
        message: 'Organization member not found.',
      );
    }

    final updated = await OrganizationMember.db.updateRow(
      session,
      target.copyWith(role: role),
    );

    await MeldoraHelpers.recordAudit(
      session,
      organizationId: organizationId,
      actorUserId: userId,
      actorName: actor.displayName,
      action: 'member_role_updated',
      resourceType: 'organization_member',
      resourceId: updated.id.toString(),
      details: 'Changed ${updated.displayName} role to ${role.name}.',
    );
    return updated;
  }
}
