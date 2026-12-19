// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:meldora_client/meldora_client.dart';

import '../theme/meldora_theme.dart';

class MeldoraCard extends StatelessWidget {
  const MeldoraCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
    this.color,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    return Material(
      color: color ?? MeldoraColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: borderColor ?? MeldoraColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

class MeldoraBadge extends StatelessWidget {
  const MeldoraBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class MeldoraKpiTile extends StatelessWidget {
  const MeldoraKpiTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.color = MeldoraColors.electricBlue,
    this.subtitle,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return MeldoraCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12.5,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: TextStyle(
                      color: color,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MeldoraSectionHeader extends StatelessWidget {
  const MeldoraSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

class MeldoraEmptyState extends StatelessWidget {
  const MeldoraEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: MeldoraColors.electricBlue.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: MeldoraColors.electricBlue, size: 28),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[
              const SizedBox(height: 16),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

class MeldoraErrorView extends StatelessWidget {
  const MeldoraErrorView({
    super.key,
    required this.error,
    this.onRetry,
  });

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final text = error is MeldoraException
        ? (error as MeldoraException).message
        : error.toString();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: MeldoraCard(
          borderColor: MeldoraColors.danger.withValues(alpha: 0.35),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: MeldoraColors.danger,
                size: 36,
              ),
              const SizedBox(height: 12),
              Text(
                'Unable to load data',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Retry'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Helper formatting utilities for enums and friendly error messages.
class MeldoraFormat {
  static String friendlyError(Object error) {
    if (error is MeldoraException) return error.message;
    return error.toString().replaceFirst('Exception: ', '');
  }

  static String roomCategory(RoomCategory c) => switch (c) {
    RoomCategory.teamCollaboration => 'Team Collaboration',
    RoomCategory.decisionRoom => 'Decision Room',
    RoomCategory.innovationWorkshop => 'Innovation Workshop',
    RoomCategory.enterpriseMeeting => 'Enterprise Meeting',
    RoomCategory.campusEvent => 'Campus Event',
    RoomCategory.projectRoom => 'Project Room',
  };

  static String role(OrgRole r) => switch (r) {
    OrgRole.administrator => 'Administrator',
    OrgRole.manager => 'Manager',
    OrgRole.teamLead => 'Team Lead',
    OrgRole.employee => 'Employee',
    OrgRole.guest => 'Guest',
  };

  static String priority(PriorityLevel p) => switch (p) {
    PriorityLevel.low => 'Low',
    PriorityLevel.medium => 'Medium',
    PriorityLevel.high => 'High',
    PriorityLevel.critical => 'Critical',
  };

  static Color priorityColor(PriorityLevel p) => switch (p) {
    PriorityLevel.low => MeldoraColors.textSecondary,
    PriorityLevel.medium => MeldoraColors.electricBlue,
    PriorityLevel.high => MeldoraColors.warning,
    PriorityLevel.critical => MeldoraColors.danger,
  };

  static String taskStatus(TaskStatus s) => switch (s) {
    TaskStatus.pending => 'Pending',
    TaskStatus.inProgress => 'In Progress',
    TaskStatus.blocked => 'Blocked',
    TaskStatus.completed => 'Completed',
  };

  static Color taskStatusColor(TaskStatus s) => switch (s) {
    TaskStatus.pending => MeldoraColors.textSecondary,
    TaskStatus.inProgress => MeldoraColors.electricBlue,
    TaskStatus.blocked => MeldoraColors.danger,
    TaskStatus.completed => MeldoraColors.success,
  };

  static String decisionStatus(DecisionStatus s) => switch (s) {
    DecisionStatus.pending => 'Pending',
    DecisionStatus.approved => 'Approved',
    DecisionStatus.rejected => 'Rejected',
    DecisionStatus.revisionRequested => 'Revision Requested',
  };

  static Color decisionStatusColor(DecisionStatus s) => switch (s) {
    DecisionStatus.pending => MeldoraColors.warning,
    DecisionStatus.approved => MeldoraColors.success,
    DecisionStatus.rejected => MeldoraColors.danger,
    DecisionStatus.revisionRequested => MeldoraColors.violet,
  };

  static String relativeTime(DateTime dt) {
    final diff = DateTime.now().difference(dt.toLocal());
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}

void showMeldoraSnack(
  BuildContext context,
  String message, {
  bool isError = false,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: isError ? MeldoraColors.danger : MeldoraColors.navy,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}
