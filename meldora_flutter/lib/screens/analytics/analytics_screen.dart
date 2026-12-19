// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/meldora_providers.dart';
import '../../theme/meldora_theme.dart';
import '../../widgets/meldora_widgets.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analyticsAsync = ref.watch(analyticsProvider);
    final auditsAsync = ref.watch(auditLogsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights & Audit'),
        actions: [
          IconButton(
            onPressed: () {
              ref.invalidate(analyticsProvider);
              ref.invalidate(auditLogsProvider);
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: analyticsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => MeldoraErrorView(
          error: e,
          onRetry: () => ref.invalidate(analyticsProvider),
        ),
        data: (a) => SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const MeldoraSectionHeader(
                    title: 'Enterprise Collaboration Metrics',
                    subtitle: 'Calculated live from PostgreSQL records',
                  ),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, c) {
                      final cols =
                          c.maxWidth >= 900 ? 4 : (c.maxWidth >= 520 ? 2 : 1);
                      final w = (c.maxWidth - (cols - 1) * 12) / cols;
                      final tiles = [
                        MeldoraKpiTile(
                          label: 'Total Rooms',
                          value: '${a.totalRooms}',
                          subtitle: '${a.activeRooms} active',
                          icon: Icons.groups_rounded,
                        ),
                        MeldoraKpiTile(
                          label: 'Participants',
                          value: '${a.totalParticipants}',
                          subtitle:
                              '${a.participationRate.toStringAsFixed(0)}% participation',
                          icon: Icons.people_outline_rounded,
                          color: MeldoraColors.violet,
                        ),
                        MeldoraKpiTile(
                          label: 'Ideas Submitted',
                          value: '${a.ideasSubmitted}',
                          icon: Icons.lightbulb_outline_rounded,
                          color: MeldoraColors.cyan,
                        ),
                        MeldoraKpiTile(
                          label: 'Decisions Approved',
                          value: '${a.decisionsApproved}',
                          subtitle: 'of ${a.decisionsTotal} total',
                          icon: Icons.gavel_rounded,
                          color: MeldoraColors.success,
                        ),
                        MeldoraKpiTile(
                          label: 'Tasks Created',
                          value: '${a.tasksCreated}',
                          icon: Icons.assignment_outlined,
                          color: MeldoraColors.navy,
                        ),
                        MeldoraKpiTile(
                          label: 'Completed Tasks',
                          value: '${a.tasksCompleted}',
                          subtitle:
                              '${a.completionPercentage.toStringAsFixed(1)}%',
                          icon: Icons.check_circle_outline_rounded,
                          color: MeldoraColors.success,
                        ),
                        MeldoraKpiTile(
                          label: 'In Progress',
                          value: '${a.tasksInProgress}',
                          subtitle: '${a.tasksPending} pending',
                          icon: Icons.timelapse_rounded,
                          color: MeldoraColors.electricBlue,
                        ),
                        MeldoraKpiTile(
                          label: 'Blocked / Overdue',
                          value: '${a.tasksBlocked}/${a.tasksOverdue}',
                          icon: Icons.warning_amber_rounded,
                          color: MeldoraColors.danger,
                        ),
                      ];
                      return Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          for (final t in tiles) SizedBox(width: w, child: t),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  const MeldoraSectionHeader(
                    title: 'Governance & Audit History',
                    subtitle: 'Immutable log of organization and room actions',
                  ),
                  const SizedBox(height: 10),
                  auditsAsync.when(
                    loading: () => const LinearProgressIndicator(),
                    error: (e, _) => MeldoraErrorView(error: e),
                    data: (logs) => MeldoraCard(
                      padding: const EdgeInsets.all(8),
                      child: logs.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.all(16),
                              child: Text('No audit logs recorded yet.'),
                            )
                          : Column(
                              children: [
                                for (final log in logs)
                                  ListTile(
                                    dense: true,
                                    leading: const Icon(
                                      Icons.verified_user_outlined,
                                      size: 18,
                                      color: MeldoraColors.navy,
                                    ),
                                    title: Text(log.details),
                                    subtitle: Text(
                                      '${log.actorName} · ${log.action} · ${MeldoraFormat.relativeTime(log.createdAt)}',
                                    ),
                                  ),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
