// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meldora_client/meldora_client.dart';

import '../../providers/meldora_providers.dart';
import '../../theme/meldora_theme.dart';
import '../../widgets/meldora_widgets.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncDash = ref.watch(dashboardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () => ref.invalidate(dashboardProvider),
            icon: const Icon(Icons.refresh_rounded),
          ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => context.go('/notifications'),
            icon: Badge(
              isLabelVisible:
                  (asyncDash.asData?.value.unreadNotifications ?? 0) > 0,
              label: Text(
                '${asyncDash.asData?.value.unreadNotifications ?? 0}',
              ),
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: asyncDash.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => MeldoraErrorView(
          error: err,
          onRetry: () => ref.invalidate(dashboardProvider),
        ),
        data: (dash) => RefreshIndicator(
          onRefresh: () async => ref.refresh(dashboardProvider.future),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1240),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _WelcomeBanner(dash: dash),
                    const SizedBox(height: 20),
                    _PrimaryRoomActions(hasOrg: dash.activeOrganization != null),
                    const SizedBox(height: 20),
                    _KpiGrid(analytics: dash.analytics),
                    const SizedBox(height: 24),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final twoCol = constraints.maxWidth >= 860;
                        final left = Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            MeldoraSectionHeader(
                              title: 'Active Rooms',
                              subtitle:
                                  'Shared spaces ready for collective action',
                              trailing: TextButton(
                                onPressed: () => context.go('/rooms'),
                                child: const Text('View all'),
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (dash.activeRooms.isEmpty)
                              MeldoraCard(
                                child: MeldoraEmptyState(
                                  icon: Icons.meeting_room_outlined,
                                  title: 'No active rooms yet',
                                  message: dash.activeOrganization == null
                                      ? 'Create an organization first, then launch your first room.'
                                      : 'Create a room or join one with a code.',
                                  action: FilledButton.icon(
                                    onPressed: () => context.go(
                                      dash.activeOrganization == null
                                          ? '/organization'
                                          : '/rooms/create',
                                    ),
                                    icon: const Icon(Icons.add_rounded, size: 18),
                                    label: Text(
                                      dash.activeOrganization == null
                                          ? 'Setup Organization'
                                          : 'Create Room',
                                    ),
                                  ),
                                ),
                              )
                            else
                              ...dash.activeRooms.take(5).map(
                                    (r) => Padding(
                                      padding: const EdgeInsets.only(bottom: 10),
                                      child: _RoomSummaryCard(room: r),
                                    ),
                                  ),
                            const SizedBox(height: 24),
                            MeldoraSectionHeader(
                              title: 'My Tasks',
                              subtitle: 'Action items generated from decisions',
                              trailing: TextButton(
                                onPressed: () => context.go('/tasks'),
                                child: const Text('Manage'),
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (dash.myTasks.isEmpty)
                              const MeldoraCard(
                                child: MeldoraEmptyState(
                                  icon: Icons.task_alt_rounded,
                                  title: 'No tasks assigned',
                                  message:
                                      'Tasks created from approved decisions will appear here.',
                                ),
                              )
                            else
                              ...dash.myTasks.take(5).map(
                                    (t) => Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: _TaskMiniCard(task: t),
                                    ),
                                  ),
                          ],
                        );

                        final right = Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            MeldoraSectionHeader(
                              title: 'Pending Decisions',
                              subtitle: '${dash.pendingDecisions.length} awaiting review',
                            ),
                            const SizedBox(height: 12),
                            if (dash.pendingDecisions.isEmpty)
                              const MeldoraCard(
                                child: Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Text(
                                    'All caught up — no pending decisions.',
                                  ),
                                ),
                              )
                            else
                              ...dash.pendingDecisions.take(4).map(
                                    (d) => Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: MeldoraCard(
                                        onTap: () => context.go('/rooms/${d.roomId}'),
                                        padding: const EdgeInsets.all(14),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    d.title,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium,
                                                  ),
                                                ),
                                                MeldoraBadge(
                                                  label: MeldoraFormat.decisionStatus(
                                                    d.status,
                                                  ),
                                                  color:
                                                      MeldoraFormat.decisionStatusColor(
                                                    d.status,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              d.summary,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                            const SizedBox(height: 24),
                            const MeldoraSectionHeader(
                              title: 'Recent Activity',
                              subtitle: 'Latest events across your rooms',
                            ),
                            const SizedBox(height: 12),
                            MeldoraCard(
                              padding: const EdgeInsets.all(14),
                              child: dash.recentActivities.isEmpty
                                  ? const Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Text(
                                        'No recent room activity yet.',
                                      ),
                                    )
                                  : Column(
                                      children: [
                                        for (final a in dash.recentActivities.take(8))
                                          ListTile(
                                            dense: true,
                                            contentPadding: EdgeInsets.zero,
                                            leading: CircleAvatar(
                                              radius: 16,
                                              backgroundColor: MeldoraColors
                                                  .electricBlue
                                                  .withValues(alpha: 0.12),
                                              child: const Icon(
                                                Icons.bolt_rounded,
                                                size: 16,
                                                color:
                                                    MeldoraColors.electricBlue,
                                              ),
                                            ),
                                            title: Text(
                                              a.summary,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                color: MeldoraColors.textPrimary,
                                              ),
                                            ),
                                            subtitle: Text(
                                              MeldoraFormat.relativeTime(
                                                a.createdAt,
                                              ),
                                              style: const TextStyle(
                                                fontSize: 11.5,
                                              ),
                                            ),
                                            onTap: () => context.go(
                                              '/rooms/${a.roomId}',
                                            ),
                                          ),
                                      ],
                                    ),
                            ),
                          ],
                        );

                        if (twoCol) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 3, child: left),
                              const SizedBox(width: 20),
                              Expanded(flex: 2, child: right),
                            ],
                          );
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [left, const SizedBox(height: 24), right],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.dash});
  final DashboardSummary dash;

  @override
  Widget build(BuildContext context) {
    final org = dash.activeOrganization;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: MeldoraColors.heroGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back, ${dash.profile.displayName}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                org != null
                    ? '${org.name} · ${dash.profile.designation}'
                    : 'Create or join an organization to unlock shared rooms.',
                style: const TextStyle(color: Colors.white70, fontSize: 13.5),
              ),
            ],
          ),
          InkWell(
            onTap: () => context.go('/organization'),
            borderRadius: BorderRadius.circular(999),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.corporate_fare_rounded,
                    color: MeldoraColors.cyan,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    org?.name ?? 'Set up Organization',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryRoomActions extends StatelessWidget {
  const _PrimaryRoomActions({required this.hasOrg});
  final bool hasOrg;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 600;
        final createCard = _ActionHeroTile(
          title: 'CREATE ROOM',
          subtitle:
              'Launch a shared space, generate a join code & QR, and introduce a challenge.',
          icon: Icons.add_circle_outline_rounded,
          gradient: MeldoraColors.accentGradient,
          onTap: () => context.go(hasOrg ? '/rooms/create' : '/organization'),
        );
        final joinCard = _ActionHeroTile(
          title: 'JOIN ROOM',
          subtitle:
              'Enter a room code to collaborate, contribute ideas, vote live, and execute tasks.',
          icon: Icons.qr_code_scanner_rounded,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [MeldoraColors.navy, Color(0xFF1F3B6D)],
          ),
          onTap: () => context.go('/rooms/join'),
        );

        if (wide) {
          return Row(
            children: [
              Expanded(child: createCard),
              const SizedBox(width: 16),
              Expanded(child: joinCard),
            ],
          );
        }
        return Column(
          children: [createCard, const SizedBox(height: 12), joinCard],
        );
      },
    );
  }
}

class _ActionHeroTile extends StatelessWidget {
  const _ActionHeroTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Gradient gradient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(18);
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: MeldoraColors.navy.withValues(alpha: 0.14),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12.5,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_rounded, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _KpiGrid extends StatelessWidget {
  const _KpiGrid({required this.analytics});
  final AnalyticsSummary analytics;

  @override
  Widget build(BuildContext context) {
    final items = [
      MeldoraKpiTile(
        label: 'Active Rooms',
        value: '${analytics.activeRooms}',
        icon: Icons.groups_rounded,
        color: MeldoraColors.electricBlue,
      ),
      MeldoraKpiTile(
        label: 'Ideas Submitted',
        value: '${analytics.ideasSubmitted}',
        icon: Icons.lightbulb_outline_rounded,
        color: MeldoraColors.violet,
      ),
      MeldoraKpiTile(
        label: 'Approved Decisions',
        value: '${analytics.decisionsApproved}',
        icon: Icons.gavel_rounded,
        color: MeldoraColors.cyan,
      ),
      MeldoraKpiTile(
        label: 'Task Completion',
        value: '${analytics.completionPercentage.toStringAsFixed(0)}%',
        icon: Icons.task_alt_rounded,
        color: MeldoraColors.success,
        subtitle: '${analytics.tasksCompleted}/${analytics.tasksCreated} done',
      ),
    ];

    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 960 ? 4 : (c.maxWidth >= 520 ? 2 : 1);
        final itemWidth = (c.maxWidth - (cols - 1) * 12) / cols;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final w in items) SizedBox(width: itemWidth, child: w),
          ],
        );
      },
    );
  }
}

class _RoomSummaryCard extends StatelessWidget {
  const _RoomSummaryCard({required this.room});
  final Room room;

  @override
  Widget build(BuildContext context) {
    return MeldoraCard(
      onTap: () => context.go('/rooms/${room.id}'),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: MeldoraColors.electricBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.hub_rounded,
              color: MeldoraColors.electricBlue,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  room.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  '${MeldoraFormat.roomCategory(room.category)} · Host: ${room.hostName}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
          MeldoraBadge(
            label: room.roomCode,
            color: MeldoraColors.navy,
            icon: Icons.tag_rounded,
          ),
        ],
      ),
    );
  }
}

class _TaskMiniCard extends StatelessWidget {
  const _TaskMiniCard({required this.task});
  final ActionTask task;

  @override
  Widget build(BuildContext context) {
    final color = MeldoraFormat.taskStatusColor(task.status);
    return MeldoraCard(
      onTap: () => context.go('/rooms/${task.roomId}'),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Icon(
            task.status == TaskStatus.completed
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: color,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 14,
                  ),
                ),
                Text(
                  '${task.progressPercent}% · ${task.assigneeName ?? "Unassigned"}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          MeldoraBadge(label: MeldoraFormat.taskStatus(task.status), color: color),
        ],
      ),
    );
  }
}
