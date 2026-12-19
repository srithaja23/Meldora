// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meldora_client/meldora_client.dart';

import '../../client.dart';
import '../../providers/meldora_providers.dart';
import '../../theme/meldora_theme.dart';
import '../../widgets/meldora_widgets.dart';

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> {
  TaskStatus? _filter;

  @override
  Widget build(BuildContext context) {
    final tasksAsync = ref.watch(myTasksProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          IconButton(
            onPressed: () => ref.invalidate(myTasksProvider),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: tasksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => MeldoraErrorView(
          error: e,
          onRetry: () => ref.invalidate(myTasksProvider),
        ),
        data: (tasks) {
          final filtered = _filter == null
              ? tasks
              : tasks.where((t) => t.status == _filter).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChip(
                            label: Text('All (${tasks.length})'),
                            selected: _filter == null,
                            onSelected: (_) => setState(() => _filter = null),
                          ),
                          const SizedBox(width: 8),
                          for (final s in TaskStatus.values) ...[
                            FilterChip(
                              label: Text(
                                '${MeldoraFormat.taskStatus(s)} (${tasks.where((t) => t.status == s).length})',
                              ),
                              selected: _filter == s,
                              onSelected: (_) => setState(() => _filter = s),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (filtered.isEmpty)
                      const MeldoraCard(
                        child: MeldoraEmptyState(
                          icon: Icons.task_alt_rounded,
                          title: 'No matching tasks',
                          message:
                              'Tasks generated from decisions inside your rooms will appear here.',
                        ),
                      )
                    else
                      ...filtered.map(
                        (t) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: MeldoraCard(
                            onTap: () => context.go('/rooms/${t.roomId}'),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    MeldoraBadge(
                                      label: MeldoraFormat.priority(t.priority),
                                      color: MeldoraFormat.priorityColor(
                                        t.priority,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    MeldoraBadge(
                                      label: MeldoraFormat.taskStatus(t.status),
                                      color: MeldoraFormat.taskStatusColor(
                                        t.status,
                                      ),
                                    ),
                                    const Spacer(),
                                    PopupMenuButton<TaskStatus>(
                                      onSelected: (status) async {
                                        try {
                                          await client.task.updateTaskStatus(
                                            taskId: t.id!,
                                            status: status,
                                          );
                                          ref.invalidate(myTasksProvider);
                                          ref.invalidate(dashboardProvider);
                                        } catch (e) {
                                          if (context.mounted) {
                                            showMeldoraSnack(
                                              context,
                                              MeldoraFormat.friendlyError(e),
                                              isError: true,
                                            );
                                          }
                                        }
                                      },
                                      itemBuilder: (_) => TaskStatus.values
                                          .map(
                                            (s) => PopupMenuItem(
                                              value: s,
                                              child: Text(
                                                MeldoraFormat.taskStatus(s),
                                              ),
                                            ),
                                          )
                                          .toList(),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  t.title,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                if (t.description.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    t.description,
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ],
                                const SizedBox(height: 10),
                                LinearProgressIndicator(
                                  value: (t.progressPercent / 100).clamp(0, 1),
                                  minHeight: 6,
                                  borderRadius: BorderRadius.circular(999),
                                  backgroundColor: MeldoraColors.background,
                                  color: MeldoraFormat.taskStatusColor(t.status),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Assignee: ${t.assigneeName ?? "Unassigned"} · ${t.progressPercent}%',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ),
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
