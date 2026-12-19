// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meldora_client/meldora_client.dart';

import '../../client.dart';
import '../../providers/meldora_providers.dart';
import '../../theme/meldora_theme.dart';
import '../../widgets/meldora_widgets.dart';

class OrganizationScreen extends ConsumerStatefulWidget {
  const OrganizationScreen({super.key});

  @override
  ConsumerState<OrganizationScreen> createState() => _OrganizationScreenState();
}

class _OrganizationScreenState extends ConsumerState<OrganizationScreen> {
  int? _selectedOrgId;

  Future<void> _showCreateOrgDialog() async {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final indCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Create Organization'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Organization name'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: indCtrl,
                decoration: const InputDecoration(
                  labelText: 'Industry (e.g. Enterprise Tech, Education)',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      final org = await client.organization.createOrganization(
        name: nameCtrl.text,
        industry: indCtrl.text.isEmpty ? null : indCtrl.text,
        description: descCtrl.text.isEmpty ? null : descCtrl.text,
      );
      setState(() => _selectedOrgId = org.id);
      ref.invalidate(organizationsProvider);
      ref.invalidate(dashboardProvider);
      if (mounted) showMeldoraSnack(context, 'Created "${org.name}".');
    } catch (e) {
      if (mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  Future<void> _showAcceptInviteDialog() async {
    final codeCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Accept Organization Invitation'),
        content: TextField(
          controller: codeCtrl,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(
            labelText: 'Invite code',
            hintText: 'INV-XXXXXX',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Join'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      final member = await client.organization.acceptInvitation(codeCtrl.text);
      setState(() => _selectedOrgId = member.organizationId);
      ref.invalidate(organizationsProvider);
      ref.invalidate(dashboardProvider);
      if (mounted) showMeldoraSnack(context, 'Joined organization!');
    } catch (e) {
      if (mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  Future<void> _showCreateDepartmentDialog(int orgId) async {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Department'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Department name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await client.organization.createDepartment(
        organizationId: orgId,
        name: nameCtrl.text,
        description: descCtrl.text.isEmpty ? null : descCtrl.text,
      );
      ref.invalidate(organizationOverviewProvider(orgId));
      if (mounted) showMeldoraSnack(context, 'Department added.');
    } catch (e) {
      if (mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  Future<void> _showInviteMemberDialog(OrganizationOverview overview) async {
    final emailCtrl = TextEditingController();
    OrgRole selectedRole = OrgRole.employee;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Invite Member'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: 'Work email'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<OrgRole>(
                initialValue: selectedRole,
                decoration: const InputDecoration(labelText: 'Role'),
                items: OrgRole.values
                    .map(
                      (r) => DropdownMenuItem(
                        value: r,
                        child: Text(MeldoraFormat.role(r)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setLocal(() => selectedRole = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Generate Invite'),
            ),
          ],
        ),
      ),
    );
    if (ok != true || !mounted) return;
    try {
      final inv = await client.organization.createInvitation(
        organizationId: overview.organization.id!,
        email: emailCtrl.text,
        role: selectedRole,
      );
      ref.invalidate(organizationOverviewProvider(overview.organization.id!));
      if (mounted) {
        showMeldoraSnack(
          context,
          'Invite created! Code: ${inv.inviteCode}',
        );
      }
    } catch (e) {
      if (mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final orgsAsync = ref.watch(organizationsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Organization'),
        actions: [
          TextButton.icon(
            onPressed: _showAcceptInviteDialog,
            icon: const Icon(Icons.mark_email_read_outlined, size: 18),
            label: const Text('Accept Invite'),
          ),
          const SizedBox(width: 4),
          FilledButton.icon(
            onPressed: _showCreateOrgDialog,
            icon: const Icon(Icons.add_business_rounded, size: 18),
            label: const Text('New Org'),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: orgsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => MeldoraErrorView(
          error: e,
          onRetry: () => ref.invalidate(organizationsProvider),
        ),
        data: (orgs) {
          if (orgs.isEmpty) {
            return MeldoraEmptyState(
              icon: Icons.corporate_fare_rounded,
              title: 'No organization yet',
              message:
                  'Create your enterprise workspace or accept an invite code to start collaborating.',
              action: Wrap(
                spacing: 12,
                children: [
                  FilledButton.icon(
                    onPressed: _showCreateOrgDialog,
                    icon: const Icon(Icons.add_business_rounded),
                    label: const Text('Create Organization'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _showAcceptInviteDialog,
                    icon: const Icon(Icons.vpn_key_outlined),
                    label: const Text('Join with Invite Code'),
                  ),
                ],
              ),
            );
          }

          final activeId = _selectedOrgId ?? orgs.first.id!;
          final overviewAsync = ref.watch(organizationOverviewProvider(activeId));

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (orgs.length > 1) ...[
                      Wrap(
                        spacing: 8,
                        children: orgs
                            .map(
                              (o) => ChoiceChip(
                                label: Text(o.name),
                                selected: o.id == activeId,
                                onSelected: (_) =>
                                    setState(() => _selectedOrgId = o.id),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 16),
                    ],
                    overviewAsync.when(
                      loading: () => const Padding(
                        padding: EdgeInsets.all(40),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (e, _) => MeldoraErrorView(
                        error: e,
                        onRetry: () => ref.invalidate(
                          organizationOverviewProvider(activeId),
                        ),
                      ),
                      data: (ov) {
                        final canManage =
                            ov.myRole == OrgRole.administrator ||
                            ov.myRole == OrgRole.manager;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            MeldoraCard(
                              child: Wrap(
                                spacing: 20,
                                runSpacing: 16,
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        ov.organization.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        ov.organization.description ??
                                            ov.organization.industry ??
                                            'Enterprise workspace',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                      const SizedBox(height: 8),
                                      MeldoraBadge(
                                        label:
                                            'Your role: ${MeldoraFormat.role(ov.myRole)}',
                                        color: MeldoraColors.electricBlue,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      MeldoraBadge(
                                        label: '${ov.members.length} members',
                                        color: MeldoraColors.navy,
                                      ),
                                      const SizedBox(width: 8),
                                      MeldoraBadge(
                                        label: '${ov.roomCount} rooms',
                                        color: MeldoraColors.violet,
                                      ),
                                      const SizedBox(width: 8),
                                      MeldoraBadge(
                                        label: '${ov.activeTaskCount} active tasks',
                                        color: MeldoraColors.cyan,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            MeldoraSectionHeader(
                              title: 'Departments',
                              trailing: canManage
                                  ? OutlinedButton.icon(
                                      onPressed: () =>
                                          _showCreateDepartmentDialog(activeId),
                                      icon: const Icon(Icons.add, size: 16),
                                      label: const Text('Add'),
                                    )
                                  : null,
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: ov.departments
                                  .map(
                                    (d) => SizedBox(
                                      width: 260,
                                      child: MeldoraCard(
                                        padding: const EdgeInsets.all(14),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              d.name,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium,
                                            ),
                                            if (d.description != null)
                                              Text(
                                                d.description!,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium,
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                            const SizedBox(height: 24),
                            MeldoraSectionHeader(
                              title: 'Members',
                              trailing: canManage
                                  ? FilledButton.icon(
                                      onPressed: () =>
                                          _showInviteMemberDialog(ov),
                                      icon: const Icon(
                                        Icons.person_add_alt_1_rounded,
                                        size: 16,
                                      ),
                                      label: const Text('Invite Member'),
                                    )
                                  : null,
                            ),
                            const SizedBox(height: 10),
                            MeldoraCard(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                children: [
                                  for (final m in ov.members)
                                    ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor: MeldoraColors
                                            .electricBlue
                                            .withValues(alpha: 0.12),
                                        child: Text(
                                          m.displayName.isNotEmpty
                                              ? m.displayName[0].toUpperCase()
                                              : 'M',
                                          style: const TextStyle(
                                            color: MeldoraColors.electricBlue,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      title: Text(m.displayName),
                                      subtitle: Text(
                                        '${m.email} · ${m.designation}',
                                      ),
                                      trailing: MeldoraBadge(
                                        label: MeldoraFormat.role(m.role),
                                        color: MeldoraColors.violet,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            if (ov.invitations.isNotEmpty) ...[
                              const SizedBox(height: 24),
                              const MeldoraSectionHeader(
                                title: 'Pending Invitations',
                              ),
                              const SizedBox(height: 10),
                              MeldoraCard(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  children: [
                                    for (final inv in ov.invitations)
                                      ListTile(
                                        leading: const Icon(
                                          Icons.mail_outline_rounded,
                                          color: MeldoraColors.electricBlue,
                                        ),
                                        title: Text(inv.email),
                                        subtitle: Text(
                                          'Role: ${MeldoraFormat.role(inv.role)} · Code: ${inv.inviteCode}',
                                        ),
                                        trailing: MeldoraBadge(
                                          label: inv.inviteCode,
                                          color: MeldoraColors.navy,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
