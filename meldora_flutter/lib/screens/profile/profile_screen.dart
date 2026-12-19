// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../client.dart';
import '../../providers/meldora_providers.dart';
import '../../theme/meldora_theme.dart';
import '../../widgets/meldora_widgets.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _nameCtrl = TextEditingController();
  final _desigCtrl = TextEditingController();
  bool _loaded = false;
  bool _saving = false;
  String? _pingResult;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _desigCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await client.profile.updateProfile(
        displayName: _nameCtrl.text,
        designation: _desigCtrl.text,
      );
      ref.invalidate(dashboardProvider);
      if (mounted) showMeldoraSnack(context, 'Profile updated.');
    } catch (e) {
      if (mounted) {
        showMeldoraSnack(context, MeldoraFormat.friendlyError(e), isError: true);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _pingBackend() async {
    try {
      final g = await client.greeting.hello('MELDORA');
      setState(() => _pingResult = '${g.message} (${g.author})');
    } catch (e) {
      setState(() => _pingResult = 'Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final dashAsync = ref.watch(dashboardProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Connection')),
      body: dashAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => MeldoraErrorView(error: e),
        data: (dash) {
          if (!_loaded) {
            _nameCtrl.text = dash.profile.displayName;
            _desigCtrl.text = dash.profile.designation;
            _loaded = true;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    MeldoraCard(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 28,
                                backgroundColor: MeldoraColors.electricBlue
                                    .withValues(alpha: 0.14),
                                child: Text(
                                  dash.profile.displayName.isNotEmpty
                                      ? dash.profile.displayName[0]
                                          .toUpperCase()
                                      : 'M',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: MeldoraColors.electricBlue,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      dash.profile.displayName,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge,
                                    ),
                                    Text(
                                      dash.profile.email,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: _nameCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Display name',
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _desigCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Designation',
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: _saving ? null : _save,
                            child: const Text('Save Changes'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    MeldoraCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Serverpod Backend Connectivity',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Verify live communication with the Serverpod greeting endpoint.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              OutlinedButton.icon(
                                onPressed: _pingBackend,
                                icon: const Icon(Icons.wifi_tethering_rounded),
                                label: const Text('Ping Server'),
                              ),
                              if (_pingResult != null) ...[
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _pingResult!,
                                    style: const TextStyle(
                                      color: MeldoraColors.success,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () async {
                        await ref.read(authNotifierProvider).signOut();
                        if (context.mounted) context.go('/welcome');
                      },
                      icon: const Icon(
                        Icons.logout_rounded,
                        color: MeldoraColors.danger,
                      ),
                      label: const Text(
                        'Sign Out',
                        style: TextStyle(color: MeldoraColors.danger),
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
