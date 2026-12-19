// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../theme/meldora_theme.dart';
import '../../widgets/meldora_logo.dart';
import '../../widgets/meldora_widgets.dart';

/// Branded enterprise welcome + Serverpod authentication screen.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    final hero = Container(
      decoration: const BoxDecoration(gradient: MeldoraColors.heroGradient),
      padding: EdgeInsets.all(isWide ? 48 : 28),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const MeldoraLogo(size: 46, light: true),
            const SizedBox(height: 36),
            Text(
              'Together, ideas become action.',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: Colors.white,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Bring your team into one shared digital room to collaborate, submit ideas, vote live, approve decisions, and turn outcomes into measurable tasks.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.white70,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 32),
            const Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _WorkflowChip(Icons.link_rounded, 'Connect'),
                _WorkflowChip(Icons.groups_rounded, 'Collaborate'),
                _WorkflowChip(Icons.lightbulb_outline, 'Contribute'),
                _WorkflowChip(Icons.how_to_vote_outlined, 'Decide'),
                _WorkflowChip(Icons.task_alt_rounded, 'Execute'),
                _WorkflowChip(Icons.insights_rounded, 'Measure'),
              ],
            ),
            const SizedBox(height: 36),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.14),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.bolt_rounded, color: MeldoraColors.cyan, size: 22),
                  SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      'Powered by the Collective Action Engine · Serverpod 4.2 + PostgreSQL',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    final authPanel = Container(
      color: MeldoraColors.background,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(28),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: MeldoraCard(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Sign in to MELDORA',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                'Use your email to sign in or create an enterprise account.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              SignInWidget(
                client: client,
                onAuthenticated: () {
                  showMeldoraSnack(context, 'Welcome to MELDORA!');
                  if (context.mounted) context.go('/dashboard');
                },
                onError: (error) {
                  showMeldoraSnack(
                    context,
                    'Authentication failed: $error',
                    isError: true,
                  );
                },
              ),
              const SizedBox(height: 12),
              Text(
                'Development note: verification codes are logged in the Serverpod server console.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 11.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            Expanded(flex: 11, child: hero),
            Expanded(flex: 9, child: SingleChildScrollView(child: authPanel)),
          ],
        ),
      );
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            hero,
            authPanel,
          ],
        ),
      ),
    );
  }
}

class _WorkflowChip extends StatelessWidget {
  const _WorkflowChip(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: MeldoraColors.cyan),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
