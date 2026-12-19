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

class CreateRoomScreen extends ConsumerStatefulWidget {
  const CreateRoomScreen({super.key});

  @override
  ConsumerState<CreateRoomScreen> createState() => _CreateRoomScreenState();
}

class _CreateRoomScreenState extends ConsumerState<CreateRoomScreen> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _capacityCtrl = TextEditingController(text: '30');

  int? _orgId;
  RoomCategory _category = RoomCategory.decisionRoom;
  RoomVisibility _visibility = RoomVisibility.organization;
  bool _allowGuestJoin = false;
  bool _allowParticipantIdeas = true;
  bool _allowParticipantComments = true;
  bool _submitting = false;
  Room? _createdRoom;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _capacityCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_orgId == null) {
      showMeldoraSnack(
        context,
        'Create an organization first before creating a room.',
        isError: true,
      );
      return;
    }
    final capacity = int.tryParse(_capacityCtrl.text.trim()) ?? 30;
    setState(() => _submitting = true);
    try {
      final room = await client.room.createRoom(
        organizationId: _orgId!,
        name: _nameCtrl.text,
        description: _descCtrl.text,
        category: _category,
        capacity: capacity,
        visibility: _visibility,
        allowGuestJoin: _allowGuestJoin,
        allowParticipantIdeas: _allowParticipantIdeas,
        allowParticipantComments: _allowParticipantComments,
      );
      ref.invalidate(roomsProvider);
      ref.invalidate(dashboardProvider);
      setState(() => _createdRoom = room);
    } catch (e) {
      if (mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_createdRoom != null) {
      final room = _createdRoom!;
      return Scaffold(
        appBar: AppBar(title: const Text('Room Ready')),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: MeldoraCard(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      color: MeldoraColors.success,
                      size: 48,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      room.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Share this QR code or join code with participants.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: MeldoraColors.border),
                      ),
                      child: QrImageView(
                        data: 'meldora://room/${room.roomCode}',
                        version: QrVersions.auto,
                        size: 200,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SelectableText(
                      room.roomCode,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            letterSpacing: 3,
                            color: MeldoraColors.navy,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {
                            Clipboard.setData(
                              ClipboardData(text: room.roomCode),
                            );
                            showMeldoraSnack(context, 'Room code copied!');
                          },
                          icon: const Icon(Icons.copy_rounded, size: 16),
                          label: const Text('Copy Code'),
                        ),
                        FilledButton.icon(
                          onPressed: () => context.go('/rooms/${room.id}'),
                          icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                          label: const Text('Enter Room'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final orgsAsync = ref.watch(organizationsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Create Collaboration Room')),
      body: orgsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => MeldoraErrorView(error: e),
        data: (orgs) {
          if (orgs.isEmpty) {
            return MeldoraEmptyState(
              icon: Icons.corporate_fare_rounded,
              title: 'Organization required',
              message:
                  'Create or join an organization before creating a collaboration room.',
              action: FilledButton(
                onPressed: () => context.go('/organization'),
                child: const Text('Go to Organization'),
              ),
            );
          }
          _orgId ??= orgs.first.id;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: MeldoraCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Configure your shared digital room',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 18),
                      DropdownButtonFormField<int>(
                        initialValue: _orgId,
                        decoration:
                            const InputDecoration(labelText: 'Organization'),
                        items: orgs
                            .map(
                              (o) => DropdownMenuItem(
                                value: o.id,
                                child: Text(o.name),
                              ),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => _orgId = v),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Room name',
                          hintText: 'e.g. Q1 Product Launch Decision Room',
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _descCtrl,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Description / goal',
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<RoomCategory>(
                              initialValue: _category,
                              decoration: const InputDecoration(
                                labelText: 'Category',
                              ),
                              items: RoomCategory.values
                                  .map(
                                    (c) => DropdownMenuItem(
                                      value: c,
                                      child: Text(
                                        MeldoraFormat.roomCategory(c),
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) setState(() => _category = v);
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 130,
                            child: TextField(
                              controller: _capacityCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Capacity',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<RoomVisibility>(
                        initialValue: _visibility,
                        decoration:
                            const InputDecoration(labelText: 'Visibility'),
                        items: RoomVisibility.values
                            .map(
                              (v) => DropdownMenuItem(
                                value: v,
                                child: Text(v.name),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _visibility = v);
                        },
                      ),
                      const SizedBox(height: 12),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Allow participant ideas'),
                        value: _allowParticipantIdeas,
                        onChanged: (v) =>
                            setState(() => _allowParticipantIdeas = v),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Allow participant comments'),
                        value: _allowParticipantComments,
                        onChanged: (v) =>
                            setState(() => _allowParticipantComments = v),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Allow external guest join by code'),
                        value: _allowGuestJoin,
                        onChanged: (v) => setState(() => _allowGuestJoin = v),
                      ),
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        onPressed: _submitting ? null : _submit,
                        icon: _submitting
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.qr_code_2_rounded),
                        label: const Text('Create Room & Generate QR Code'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
