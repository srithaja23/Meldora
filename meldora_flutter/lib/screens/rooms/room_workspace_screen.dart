import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meldora_client/meldora_client.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../client.dart';
import '../../providers/meldora_providers.dart';
import '../../theme/meldora_theme.dart';
import '../../widgets/meldora_widgets.dart';

/// Shared real-time collaboration workspace powered by Serverpod streams.
class RoomWorkspaceScreen extends ConsumerStatefulWidget {
  const RoomWorkspaceScreen({super.key, required this.roomId});
  final int roomId;

  @override
  ConsumerState<RoomWorkspaceScreen> createState() =>
      _RoomWorkspaceScreenState();
}

class _RoomWorkspaceScreenState extends ConsumerState<RoomWorkspaceScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 8, vsync: this);
  Timer? _momentTicker;

  @override
  void initState() {
    super.initState();
    _momentTicker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _momentTicker?.cancel();
    _tabs.dispose();
    super.dispose();
  }

  void _refreshRoom() {
    ref.invalidate(roomSnapshotProvider(widget.roomId));
    ref.invalidate(outcomeSummaryProvider(widget.roomId));
    ref.invalidate(dashboardProvider);
  }

  Future<void> _showQrDialog(Room room) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(room.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: MeldoraColors.border),
              ),
              child: QrImageView(
                data: 'meldora://room/${room.roomCode}',
                size: 190,
              ),
            ),
            const SizedBox(height: 12),
            SelectableText(
              room.roomCode,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: 3,
                color: MeldoraColors.navy,
              ),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: room.roomCode));
              showMeldoraSnack(context, 'Room code copied!');
            },
            icon: const Icon(Icons.copy_rounded, size: 16),
            label: const Text('Copy Code'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _leaveRoom() async {
    try {
      await client.room.leaveRoom(widget.roomId);
      ref.invalidate(roomsProvider);
      ref.invalidate(dashboardProvider);
      if (mounted) context.go('/rooms');
    } catch (e) {
      if (mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  Future<void> _triggerMomentDialog() async {
    final titleCtrl = TextEditingController(text: 'Synchronized Vote Countdown');
    final msgCtrl = TextEditingController(
      text: 'All participants: lock in your top idea before the timer hits zero!',
    );
    final durCtrl = TextEditingController(text: '30');
    CollectiveMomentType type = CollectiveMomentType.countdown;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Trigger Collective Moment'),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<CollectiveMomentType>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Event type'),
                  items: CollectiveMomentType.values
                      .map((t) => DropdownMenuItem(value: t, child: Text(t.name)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => type = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: msgCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Message'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: durCtrl,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Duration (seconds)'),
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
              child: const Text('Broadcast Live'),
            ),
          ],
        ),
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await client.collaboration.triggerCollectiveMoment(
        roomId: widget.roomId,
        type: type,
        title: titleCtrl.text,
        message: msgCtrl.text,
        durationSeconds: int.tryParse(durCtrl.text) ?? 30,
      );
      _refreshRoom();
    } catch (e) {
      if (mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Subscribe to real Serverpod WebSocket event stream for this room.
    ref.listen<AsyncValue<RoomEvent>>(
      roomEventStreamProvider(widget.roomId),
      (_, next) {
        if (next.hasValue) {
          _refreshRoom();
        }
      },
    );

    final snapAsync = ref.watch(roomSnapshotProvider(widget.roomId));
    return snapAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        appBar: AppBar(title: const Text('Collaboration Room')),
        body: MeldoraErrorView(error: err, onRetry: _refreshRoom),
      ),
      data: (snap) {
        final room = snap.room;
        final onlineCount = snap.participants.where((p) => p.isOnline).length;
        final myProfile = ref.watch(dashboardProvider).asData?.value.profile;
        final myParticipant = snap.participants
            .where((p) => myProfile != null && p.authUserId == myProfile.authUserId)
            .firstOrNull;
        final canHost = myParticipant != null &&
            (myParticipant.isHost ||
                myParticipant.role == OrgRole.administrator ||
                myParticipant.role == OrgRole.manager);

        final activeMoment = snap.activeMoment;
        final remainingSecs = activeMoment != null
            ? activeMoment.endsAt.difference(DateTime.now().toUtc()).inSeconds
            : 0;

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.go('/rooms'),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(room.name, overflow: TextOverflow.ellipsis),
                Text(
                  '${room.roomCode} · $onlineCount/${snap.participants.length} online · ${MeldoraFormat.roomCategory(room.category)}',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: MeldoraColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Show QR & Join Code',
                onPressed: () => _showQrDialog(room),
                icon: const Icon(Icons.qr_code_2_rounded),
              ),
              if (canHost)
                IconButton(
                  tooltip: 'Trigger Collective Moment',
                  onPressed: _triggerMomentDialog,
                  icon: const Icon(
                    Icons.bolt_rounded,
                    color: MeldoraColors.violet,
                  ),
                ),
              IconButton(
                tooltip: 'Refresh',
                onPressed: _refreshRoom,
                icon: const Icon(Icons.refresh_rounded),
              ),
              PopupMenuButton<String>(
                onSelected: (value) async {
                  if (value == 'leave') {
                    await _leaveRoom();
                  } else if (value == 'close') {
                    try {
                      await client.room.updateRoomStatus(
                        roomId: room.id!,
                        status: room.status == RoomStatus.active
                            ? RoomStatus.closed
                            : RoomStatus.active,
                      );
                      _refreshRoom();
                    } catch (e) {
                      if (context.mounted) {
                        showMeldoraSnack(
                          context,
                          MeldoraFormat.friendlyError(e),
                          isError: true,
                        );
                      }
                    }
                  }
                },
                itemBuilder: (_) => [
                  if (canHost)
                    PopupMenuItem(
                      value: 'close',
                      child: Text(
                        room.status == RoomStatus.active
                            ? 'Close Room'
                            : 'Reopen Room',
                      ),
                    ),
                  const PopupMenuItem(
                    value: 'leave',
                    child: Text('Leave Room'),
                  ),
                ],
              ),
            ],
            bottom: TabBar(
              controller: _tabs,
              isScrollable: true,
              tabs: [
                const Tab(text: 'Overview'),
                Tab(text: 'Participants (${snap.participants.length})'),
                Tab(text: 'Discussion (${snap.messages.length})'),
                Tab(text: 'Ideas (${snap.ideas.length})'),
                Tab(text: 'Voting (${snap.votingSessions.length})'),
                Tab(text: 'Decisions (${snap.decisions.length})'),
                Tab(text: 'Tasks (${snap.tasks.length})'),
                const Tab(text: 'Activity'),
              ],
            ),
          ),
          body: Column(
            children: [
              if (activeMoment != null && remainingSecs > 0)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: const BoxDecoration(
                    gradient: MeldoraColors.accentGradient,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.bolt_rounded, color: Colors.white),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'COLLECTIVE MOMENT · ${activeMoment.title}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 12.5,
                              ),
                            ),
                            Text(
                              activeMoment.message,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          '${remainingSecs}s',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: TabBarView(
                  controller: _tabs,
                  children: [
                    _OverviewTab(
                      snap: snap,
                      canHost: canHost,
                      onChanged: _refreshRoom,
                    ),
                    _ParticipantsTab(snap: snap),
                    _DiscussionTab(
                      roomId: room.id!,
                      messages: snap.messages,
                      canAnnounce: canHost,
                      onChanged: _refreshRoom,
                    ),
                    _IdeasTab(
                      snap: snap,
                      onChanged: _refreshRoom,
                    ),
                    _VotingTab(
                      snap: snap,
                      canHost: canHost,
                      onChanged: _refreshRoom,
                    ),
                    _DecisionsTab(
                      snap: snap,
                      canHost: canHost,
                      onChanged: _refreshRoom,
                    ),
                    _TasksTab(
                      snap: snap,
                      canHost: canHost,
                      onChanged: _refreshRoom,
                    ),
                    _ActivityTab(activities: snap.activities),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _OverviewTab extends ConsumerWidget {
  const _OverviewTab({
    required this.snap,
    required this.canHost,
    required this.onChanged,
  });

  final RoomSnapshot snap;
  final bool canHost;
  final VoidCallback onChanged;

  Future<void> _addChallenge(BuildContext context) async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    PriorityLevel priority = PriorityLevel.high;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Introduce Business Challenge'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Challenge title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<PriorityLevel>(
                  initialValue: priority,
                  decoration: const InputDecoration(labelText: 'Priority'),
                  items: PriorityLevel.values
                      .map(
                        (p) => DropdownMenuItem(
                          value: p,
                          child: Text(MeldoraFormat.priority(p)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => priority = v);
                  },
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
              child: const Text('Publish Challenge'),
            ),
          ],
        ),
      ),
    );
    if (ok != true || !context.mounted) return;
    try {
      await client.collaboration.createChallenge(
        roomId: snap.room.id!,
        title: titleCtrl.text,
        description: descCtrl.text,
        priority: priority,
      );
      onChanged();
    } catch (e) {
      if (context.mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final outcomeAsync = ref.watch(outcomeSummaryProvider(snap.room.id!));
    final currentChallenge = snap.challenges.firstOrNull;
    final online = snap.participants.where((p) => p.isOnline).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1040),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MeldoraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        MeldoraBadge(
                          label: MeldoraFormat.roomCategory(snap.room.category),
                          color: MeldoraColors.electricBlue,
                        ),
                        const SizedBox(width: 8),
                        MeldoraBadge(
                          label: snap.room.status.name.toUpperCase(),
                          color: snap.room.status == RoomStatus.active
                              ? MeldoraColors.success
                              : MeldoraColors.textSecondary,
                        ),
                        const Spacer(),
                        Text(
                          'Host: ${snap.room.hostName}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      snap.room.description.isEmpty
                          ? 'Shared MELDORA collaboration workspace.'
                          : snap.room.description,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        MeldoraBadge(
                          label: '$online online / ${snap.participants.length} joined (cap ${snap.room.capacity})',
                          color: MeldoraColors.success,
                          icon: Icons.circle,
                        ),
                        MeldoraBadge(
                          label: '${snap.ideas.length} ideas',
                          color: MeldoraColors.violet,
                        ),
                        MeldoraBadge(
                          label: '${snap.decisions.length} decisions',
                          color: MeldoraColors.cyan,
                        ),
                        MeldoraBadge(
                          label: '${snap.tasks.length} tasks',
                          color: MeldoraColors.navy,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              MeldoraSectionHeader(
                title: 'Collective Action Engine — Current Challenge',
                subtitle: 'Challenge → Ideas → Live Vote → Decision → Tasks → Outcome',
                trailing: canHost
                    ? FilledButton.icon(
                        onPressed: () => _addChallenge(context),
                        icon: const Icon(Icons.flag_outlined, size: 16),
                        label: const Text('New Challenge'),
                      )
                    : null,
              ),
              const SizedBox(height: 10),
              if (currentChallenge == null)
                const MeldoraCard(
                  child: MeldoraEmptyState(
                    icon: Icons.flag_outlined,
                    title: 'No challenge published yet',
                    message:
                        'The room host can introduce a problem statement to kick off collective ideation.',
                  ),
                )
              else
                MeldoraCard(
                  borderColor: MeldoraColors.electricBlue.withValues(alpha: 0.3),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          MeldoraBadge(
                            label: MeldoraFormat.priority(
                              currentChallenge.priority,
                            ),
                            color: MeldoraFormat.priorityColor(
                              currentChallenge.priority,
                            ),
                          ),
                          const SizedBox(width: 8),
                          MeldoraBadge(
                            label: currentChallenge.status.name.toUpperCase(),
                            color: MeldoraColors.violet,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        currentChallenge.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        currentChallenge.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 18),
              const MeldoraSectionHeader(title: 'Decision-to-Action Outcome'),
              const SizedBox(height: 10),
              outcomeAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text(MeldoraFormat.friendlyError(e)),
                data: (out) => MeldoraCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        children: [
                          MeldoraBadge(
                            label: '${out.ideasCount} ideas',
                            color: MeldoraColors.violet,
                          ),
                          MeldoraBadge(
                            label: '${out.totalVotes} votes cast',
                            color: MeldoraColors.electricBlue,
                          ),
                          if (out.winningLabel != null)
                            MeldoraBadge(
                              label: 'Top choice: ${out.winningLabel}',
                              color: MeldoraColors.success,
                            ),
                          MeldoraBadge(
                            label:
                                '${out.tasksCompleted}/${out.tasksCreated} tasks completed',
                            color: MeldoraColors.navy,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      LinearProgressIndicator(
                        value: (out.completionPercent / 100).clamp(0, 1),
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(999),
                        backgroundColor: MeldoraColors.border,
                        color: MeldoraColors.success,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${out.completionPercent.toStringAsFixed(1)}% execution complete (${out.remainingTasks.length} remaining)',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ParticipantsTab extends StatelessWidget {
  const _ParticipantsTab({required this.snap});
  final RoomSnapshot snap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: snap.participants.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final p = snap.participants[i];
        return MeldoraCard(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    backgroundColor:
                        MeldoraColors.electricBlue.withValues(alpha: 0.12),
                    child: Text(
                      p.displayName.isNotEmpty
                          ? p.displayName[0].toUpperCase()
                          : '?',
                      style: const TextStyle(
                        color: MeldoraColors.electricBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 11,
                      height: 11,
                      decoration: BoxDecoration(
                        color: p.isOnline
                            ? MeldoraColors.success
                            : MeldoraColors.textSecondary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.displayName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      p.email.isEmpty ? 'Participant' : p.email,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              if (p.isHost) ...[
                const MeldoraBadge(
                  label: 'Host',
                  color: MeldoraColors.electricBlue,
                ),
                const SizedBox(width: 6),
              ],
              MeldoraBadge(
                label: MeldoraFormat.role(p.role),
                color: MeldoraColors.violet,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DiscussionTab extends StatefulWidget {
  const _DiscussionTab({
    required this.roomId,
    required this.messages,
    required this.canAnnounce,
    required this.onChanged,
  });

  final int roomId;
  final List<DiscussionMessage> messages;
  final bool canAnnounce;
  final VoidCallback onChanged;

  @override
  State<_DiscussionTab> createState() => _DiscussionTabState();
}

class _DiscussionTabState extends State<_DiscussionTab> {
  final _ctrl = TextEditingController();
  bool _isAnnouncement = false;
  bool _sending = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_ctrl.text.trim().isEmpty) return;
    setState(() => _sending = true);
    try {
      await client.collaboration.postMessage(
        roomId: widget.roomId,
        content: _ctrl.text,
        isAnnouncement: _isAnnouncement,
      );
      _ctrl.clear();
      setState(() => _isAnnouncement = false);
      widget.onChanged();
    } catch (e) {
      if (mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: widget.messages.isEmpty
              ? const MeldoraEmptyState(
                  icon: Icons.chat_bubble_outline_rounded,
                  title: 'No discussion yet',
                  message: 'Start the conversation with your team.',
                )
              : ListView.separated(
                  reverse: true,
                  padding: const EdgeInsets.all(20),
                  itemCount: widget.messages.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final m = widget.messages[i];
                    return MeldoraCard(
                      color: m.isAnnouncement
                          ? MeldoraColors.electricBlue.withValues(alpha: 0.08)
                          : null,
                      borderColor: m.isAnnouncement
                          ? MeldoraColors.electricBlue.withValues(alpha: 0.35)
                          : null,
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              if (m.isAnnouncement) ...[
                                const MeldoraBadge(
                                  label: 'Announcement',
                                  color: MeldoraColors.electricBlue,
                                  icon: Icons.campaign_rounded,
                                ),
                                const SizedBox(width: 8),
                              ],
                              Text(
                                m.authorName,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const Spacer(),
                              Text(
                                MeldoraFormat.relativeTime(m.createdAt),
                                style: const TextStyle(fontSize: 11.5),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(m.content),
                        ],
                      ),
                    );
                  },
                ),
        ),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: const BoxDecoration(
            color: MeldoraColors.surface,
            border: Border(top: BorderSide(color: MeldoraColors.border)),
          ),
          child: Row(
            children: [
              if (widget.canAnnounce)
                IconButton(
                  tooltip: 'Mark as Announcement',
                  onPressed: () =>
                      setState(() => _isAnnouncement = !_isAnnouncement),
                  icon: Icon(
                    Icons.campaign_rounded,
                    color: _isAnnouncement
                        ? MeldoraColors.electricBlue
                        : MeldoraColors.textSecondary,
                  ),
                ),
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  onSubmitted: (_) => _send(),
                  decoration: InputDecoration(
                    hintText: _isAnnouncement
                        ? 'Broadcast an announcement...'
                        : 'Share a thought or feedback...',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                onPressed: _sending ? null : _send,
                child: const Icon(Icons.send_rounded, size: 18),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _IdeasTab extends StatelessWidget {
  const _IdeasTab({required this.snap, required this.onChanged});
  final RoomSnapshot snap;
  final VoidCallback onChanged;

  Future<void> _submitIdea(BuildContext context) async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Submit Idea'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Idea title'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descCtrl,
                maxLines: 3,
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
            child: const Text('Submit'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    try {
      await client.collaboration.submitIdea(
        roomId: snap.room.id!,
        challengeId: snap.challenges.firstOrNull?.id,
        title: titleCtrl.text,
        description: descCtrl.text,
      );
      onChanged();
    } catch (e) {
      if (context.mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final supportedSet = snap.mySupportedIdeaIds.toSet();
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _submitIdea(context),
        icon: const Icon(Icons.lightbulb_outline_rounded),
        label: const Text('Submit Idea'),
      ),
      body: snap.ideas.isEmpty
          ? MeldoraEmptyState(
              icon: Icons.lightbulb_outline_rounded,
              title: 'No ideas yet',
              message: 'Be the first to propose a solution.',
              action: FilledButton.icon(
                onPressed: () => _submitIdea(context),
                icon: const Icon(Icons.add),
                label: const Text('Submit Idea'),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 88),
              itemCount: snap.ideas.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final idea = snap.ideas[i];
                final isSupported = supportedSet.contains(idea.id);
                return MeldoraCard(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () async {
                          try {
                            await client.collaboration
                                .toggleIdeaSupport(idea.id!);
                            onChanged();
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
                        child: Container(
                          width: 56,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSupported
                                ? MeldoraColors.electricBlue
                                : MeldoraColors.background,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSupported
                                  ? MeldoraColors.electricBlue
                                  : MeldoraColors.border,
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.thumb_up_rounded,
                                size: 18,
                                color: isSupported
                                    ? Colors.white
                                    : MeldoraColors.textSecondary,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${idea.supportCount}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: isSupported
                                      ? Colors.white
                                      : MeldoraColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              idea.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              idea.description,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'By ${idea.authorName} · ${MeldoraFormat.relativeTime(idea.createdAt)}',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: MeldoraColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _VotingTab extends StatelessWidget {
  const _VotingTab({
    required this.snap,
    required this.canHost,
    required this.onChanged,
  });

  final RoomSnapshot snap;
  final bool canHost;
  final VoidCallback onChanged;

  Future<void> _createPoll(BuildContext context) async {
    final titleCtrl = TextEditingController(
      text: snap.challenges.firstOrNull?.title ?? 'Select Best Proposal',
    );
    final optionsCtrl = TextEditingController(
      text: snap.ideas.map((i) => i.title).join('\n'),
    );
    VotingType type = VotingType.singleChoice;
    bool isAnonymous = false;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Start Live Voting Session'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Poll question'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: optionsCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Options (one per line)',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<VotingType>(
                  initialValue: type,
                  decoration: const InputDecoration(labelText: 'Voting mode'),
                  items: const [
                    DropdownMenuItem(
                      value: VotingType.singleChoice,
                      child: Text('Single Choice'),
                    ),
                    DropdownMenuItem(
                      value: VotingType.multipleChoice,
                      child: Text('Multiple Choice'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => type = v);
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Anonymous voting'),
                  value: isAnonymous,
                  onChanged: (v) => setLocal(() => isAnonymous = v),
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
              child: const Text('Open Poll'),
            ),
          ],
        ),
      ),
    );
    if (ok != true || !context.mounted) return;
    final labels = optionsCtrl.text
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    try {
      await client.collaboration.createVotingSession(
        roomId: snap.room.id!,
        challengeId: snap.challenges.firstOrNull?.id,
        title: titleCtrl.text,
        description: 'Cast your vote to move this challenge to execution.',
        votingType: type,
        isAnonymous: isAnonymous,
        optionLabels: labels,
      );
      onChanged();
    } catch (e) {
      if (context.mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final myVotes = snap.myVotedOptionIds.toSet();
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canHost
          ? FloatingActionButton.extended(
              onPressed: () => _createPoll(context),
              icon: const Icon(Icons.how_to_vote_rounded),
              label: const Text('New Poll'),
            )
          : null,
      body: snap.votingSessions.isEmpty
          ? const MeldoraEmptyState(
              icon: Icons.how_to_vote_outlined,
              title: 'No voting sessions yet',
              message:
                  'Hosts or managers can open a live poll from submitted ideas.',
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 88),
              itemCount: snap.votingSessions.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final session = snap.votingSessions[i];
                final opts = snap.votingOptions
                    .where((o) => o.votingSessionId == session.id)
                    .toList();
                final total = opts.fold<int>(0, (sum, o) => sum + o.voteCount);

                return MeldoraCard(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          MeldoraBadge(
                            label: session.status.name.toUpperCase(),
                            color: session.status == VotingStatus.open
                                ? MeldoraColors.success
                                : MeldoraColors.textSecondary,
                          ),
                          const SizedBox(width: 8),
                          MeldoraBadge(
                            label: session.isAnonymous
                                ? 'Anonymous'
                                : 'Identified',
                            color: MeldoraColors.violet,
                          ),
                          const Spacer(),
                          if (canHost && session.status == VotingStatus.open)
                            TextButton(
                              onPressed: () async {
                                try {
                                  await client.collaboration
                                      .closeVotingSession(session.id!);
                                  onChanged();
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
                              child: const Text('Close Voting'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        session.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      for (final opt in opts) ...[
                        _VoteOptionRow(
                          option: opt,
                          totalVotes: total,
                          selected: myVotes.contains(opt.id),
                          enabled: session.status == VotingStatus.open,
                          onTap: () async {
                            try {
                              await client.collaboration.castVote(
                                votingSessionId: session.id!,
                                optionIds: [opt.id!],
                              );
                              onChanged();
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
                        ),
                        const SizedBox(height: 8),
                      ],
                      Text(
                        '$total total vote(s)',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _VoteOptionRow extends StatelessWidget {
  const _VoteOptionRow({
    required this.option,
    required this.totalVotes,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final VotingOption option;
  final int totalVotes;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final pct = totalVotes == 0 ? 0.0 : option.voteCount / totalVotes;
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? MeldoraColors.electricBlue
                : MeldoraColors.border,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  size: 18,
                  color: selected
                      ? MeldoraColors.electricBlue
                      : MeldoraColors.textSecondary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    option.label,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Text(
                  '${option.voteCount} (${(pct * 100).toStringAsFixed(0)}%)',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: pct,
              minHeight: 6,
              borderRadius: BorderRadius.circular(999),
              backgroundColor: MeldoraColors.background,
              color: selected
                  ? MeldoraColors.electricBlue
                  : MeldoraColors.violet,
            ),
          ],
        ),
      ),
    );
  }
}

class _DecisionsTab extends StatelessWidget {
  const _DecisionsTab({
    required this.snap,
    required this.canHost,
    required this.onChanged,
  });

  final RoomSnapshot snap;
  final bool canHost;
  final VoidCallback onChanged;

  Future<void> _recordDecision(BuildContext context) async {
    final titleCtrl = TextEditingController();
    final sumCtrl = TextEditingController();
    final ratCtrl = TextEditingController();
    DecisionStatus status = DecisionStatus.approved;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Record Decision'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Decision title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: sumCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Summary'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: ratCtrl,
                  decoration: const InputDecoration(labelText: 'Rationale'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<DecisionStatus>(
                  initialValue: status,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: DecisionStatus.values
                      .map(
                        (s) => DropdownMenuItem(
                          value: s,
                          child: Text(MeldoraFormat.decisionStatus(s)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => status = v);
                  },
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
              child: const Text('Save Decision'),
            ),
          ],
        ),
      ),
    );
    if (ok != true || !context.mounted) return;
    try {
      await client.collaboration.recordDecision(
        roomId: snap.room.id!,
        challengeId: snap.challenges.firstOrNull?.id,
        votingSessionId: snap.votingSessions.firstOrNull?.id,
        title: titleCtrl.text,
        summary: sumCtrl.text,
        status: status,
        rationale: ratCtrl.text.isEmpty ? null : ratCtrl.text,
      );
      onChanged();
    } catch (e) {
      if (context.mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canHost
          ? FloatingActionButton.extended(
              onPressed: () => _recordDecision(context),
              icon: const Icon(Icons.gavel_rounded),
              label: const Text('Record Decision'),
            )
          : null,
      body: snap.decisions.isEmpty
          ? const MeldoraEmptyState(
              icon: Icons.gavel_outlined,
              title: 'No decisions recorded yet',
              message:
                  'Approve, reject, or request revisions once voting completes.',
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 88),
              itemCount: snap.decisions.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final d = snap.decisions[i];
                return MeldoraCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          MeldoraBadge(
                            label: MeldoraFormat.decisionStatus(d.status),
                            color: MeldoraFormat.decisionStatusColor(d.status),
                          ),
                          const Spacer(),
                          Text(
                            '${d.totalVotesSnapshot} votes',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        d.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(d.summary),
                      if (d.rationale != null && d.rationale!.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Rationale: ${d.rationale}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _TasksTab extends StatelessWidget {
  const _TasksTab({
    required this.snap,
    required this.canHost,
    required this.onChanged,
  });

  final RoomSnapshot snap;
  final bool canHost;
  final VoidCallback onChanged;

  Future<void> _createTask(BuildContext context) async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    UuidValue? assigneeId = snap.participants.firstOrNull?.authUserId;
    PriorityLevel priority = PriorityLevel.medium;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Create Action Task'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Task title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<UuidValue>(
                  initialValue: assigneeId,
                  decoration: const InputDecoration(labelText: 'Assignee'),
                  items: snap.participants
                      .map(
                        (p) => DropdownMenuItem(
                          value: p.authUserId,
                          child: Text(p.displayName),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setLocal(() => assigneeId = v),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<PriorityLevel>(
                  initialValue: priority,
                  decoration: const InputDecoration(labelText: 'Priority'),
                  items: PriorityLevel.values
                      .map(
                        (p) => DropdownMenuItem(
                          value: p,
                          child: Text(MeldoraFormat.priority(p)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => priority = v);
                  },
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
              child: const Text('Create Task'),
            ),
          ],
        ),
      ),
    );
    if (ok != true || !context.mounted) return;
    try {
      await client.task.createTask(
        roomId: snap.room.id!,
        decisionId: snap.decisions.firstOrNull?.id,
        title: titleCtrl.text,
        description: descCtrl.text,
        assigneeUserId: assigneeId,
        priority: priority,
      );
      onChanged();
    } catch (e) {
      if (context.mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createTask(context),
        icon: const Icon(Icons.add_task_rounded),
        label: const Text('New Task'),
      ),
      body: snap.tasks.isEmpty
          ? const MeldoraEmptyState(
              icon: Icons.task_alt_rounded,
              title: 'No action tasks yet',
              message: 'Convert approved decisions into accountable tasks.',
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 88),
              itemCount: snap.tasks.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final task = snap.tasks[i];
                final color = MeldoraFormat.taskStatusColor(task.status);
                return MeldoraCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          MeldoraBadge(
                            label: MeldoraFormat.priority(task.priority),
                            color: MeldoraFormat.priorityColor(task.priority),
                          ),
                          const SizedBox(width: 8),
                          MeldoraBadge(
                            label: MeldoraFormat.taskStatus(task.status),
                            color: color,
                          ),
                          const Spacer(),
                          PopupMenuButton<TaskStatus>(
                            child: const Icon(Icons.more_vert_rounded),
                            onSelected: (status) async {
                              try {
                                await client.task.updateTaskStatus(
                                  taskId: task.id!,
                                  status: status,
                                );
                                onChanged();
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
                                  (s) => DropdownMenuItem(
                                    value: s,
                                    child: Text(MeldoraFormat.taskStatus(s)),
                                  ),
                                )
                                .map(
                                  (d) => PopupMenuItem<TaskStatus>(
                                    value: d.value,
                                    child: d.child,
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        task.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if (task.description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          task.description,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: (task.progressPercent / 100).clamp(0, 1),
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(999),
                        backgroundColor: MeldoraColors.background,
                        color: color,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${task.assigneeName ?? "Unassigned"} · ${task.progressPercent}%',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _ActivityTab extends StatelessWidget {
  const _ActivityTab({required this.activities});
  final List<RoomActivity> activities;

  @override
  Widget build(BuildContext context) {
    if (activities.isEmpty) {
      return const MeldoraEmptyState(
        icon: Icons.history_rounded,
        title: 'No activity recorded yet',
        message: 'Room actions appear here in real time.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: activities.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final a = activities[i];
        return MeldoraCard(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const Icon(
                Icons.bolt_rounded,
                size: 18,
                color: MeldoraColors.electricBlue,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a.summary),
                    Text(
                      '${a.actorName} · ${a.eventType} · ${MeldoraFormat.relativeTime(a.createdAt)}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
