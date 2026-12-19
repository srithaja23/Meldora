// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../client.dart';
import '../../providers/meldora_providers.dart';
import '../../theme/meldora_theme.dart';
import '../../widgets/meldora_widgets.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncItems = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () async {
              try {
                await client.analytics.markAllNotificationsRead();
                ref.invalidate(notificationsProvider);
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
            child: const Text('Mark all read'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: asyncItems.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => MeldoraErrorView(
          error: e,
          onRetry: () => ref.invalidate(notificationsProvider),
        ),
        data: (items) {
          if (items.isEmpty) {
            return const MeldoraEmptyState(
              icon: Icons.notifications_none_rounded,
              title: 'No notifications yet',
              message:
                  'Invitations, task assignments, votes, and approved decisions appear here.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final n = items[i];
              return MeldoraCard(
                color: n.isRead
                    ? null
                    : MeldoraColors.electricBlue.withValues(alpha: 0.06),
                borderColor: n.isRead
                    ? null
                    : MeldoraColors.electricBlue.withValues(alpha: 0.3),
                onTap: () async {
                  if (!n.isRead) {
                    await client.analytics.markNotificationRead(n.id!);
                    ref.invalidate(notificationsProvider);
                    ref.invalidate(dashboardProvider);
                  }
                  if (n.roomId != null && context.mounted) {
                    context.go('/rooms/${n.roomId}');
                  }
                },
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(
                      n.isRead
                          ? Icons.notifications_outlined
                          : Icons.notifications_active_rounded,
                      color: n.isRead
                          ? MeldoraColors.textSecondary
                          : MeldoraColors.electricBlue,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            n.title,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            n.message,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            MeldoraFormat.relativeTime(n.createdAt),
                            style: const TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
