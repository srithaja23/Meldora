// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meldora_client/meldora_client.dart';

import '../../providers/meldora_providers.dart';
import '../../theme/meldora_theme.dart';
import '../../widgets/meldora_widgets.dart';

class RoomsListScreen extends ConsumerStatefulWidget {
  const RoomsListScreen({super.key});

  @override
  ConsumerState<RoomsListScreen> createState() => _RoomsListScreenState();
}

class _RoomsListScreenState extends ConsumerState<RoomsListScreen> {
  RoomCategory? _categoryFilter;

  @override
  Widget build(BuildContext context) {
    final roomsAsync = ref.watch(roomsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Collaboration Rooms'),
        actions: [
          OutlinedButton.icon(
            onPressed: () => context.go('/rooms/join'),
            icon: const Icon(Icons.qr_code_scanner_rounded, size: 18),
            label: const Text('Join'),
          ),
          const SizedBox(width: 8),
          FilledButton.icon(
            onPressed: () => context.go('/rooms/create'),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Create Room'),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: roomsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => MeldoraErrorView(
          error: e,
          onRetry: () => ref.invalidate(roomsProvider),
        ),
        data: (rooms) {
          final filtered = _categoryFilter == null
              ? rooms
              : rooms.where((r) => r.category == _categoryFilter).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChip(
                            label: const Text('All'),
                            selected: _categoryFilter == null,
                            onSelected: (_) =>
                                setState(() => _categoryFilter = null),
                          ),
                          const SizedBox(width: 8),
                          for (final c in RoomCategory.values) ...[
                            FilterChip(
                              label: Text(MeldoraFormat.roomCategory(c)),
                              selected: _categoryFilter == c,
                              onSelected: (_) =>
                                  setState(() => _categoryFilter = c),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (filtered.isEmpty)
                      MeldoraCard(
                        child: MeldoraEmptyState(
                          icon: Icons.groups_outlined,
                          title: 'No rooms found',
                          message:
                              'Create a new collaboration room or join one with a code.',
                          action: FilledButton.icon(
                            onPressed: () => context.go('/rooms/create'),
                            icon: const Icon(Icons.add_rounded),
                            label: const Text('Create Room'),
                          ),
                        ),
                      )
                    else
                      Wrap(
                        spacing: 14,
                        runSpacing: 14,
                        children: filtered.map((room) {
                          return SizedBox(
                            width: 340,
                            child: MeldoraCard(
                              onTap: () => context.go('/rooms/${room.id}'),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      MeldoraBadge(
                                        label: MeldoraFormat.roomCategory(
                                          room.category,
                                        ),
                                        color: MeldoraColors.electricBlue,
                                      ),
                                      const Spacer(),
                                      MeldoraBadge(
                                        label: room.status.name.toUpperCase(),
                                        color: room.status == RoomStatus.active
                                            ? MeldoraColors.success
                                            : MeldoraColors.textSecondary,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    room.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    room.description.isEmpty
                                        ? 'Shared collaboration workspace'
                                        : room.description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium,
                                  ),
                                  const SizedBox(height: 14),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.person_outline,
                                        size: 15,
                                        color: MeldoraColors.textSecondary,
                                      ),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          room.hostName,
                                          style: const TextStyle(fontSize: 12),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      MeldoraBadge(
                                        label: room.roomCode,
                                        color: MeldoraColors.navy,
                                        icon: Icons.tag_rounded,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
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
