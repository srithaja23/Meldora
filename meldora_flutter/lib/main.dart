// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'router/app_router.dart';
import 'theme/meldora_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: MeldoraApp()));
}

/// Root widget for the MELDORA enterprise collaboration platform.
class MeldoraApp extends ConsumerWidget {
  const MeldoraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'MELDORA — Together, ideas become action',
      debugShowCheckedModeBanner: false,
      theme: MeldoraTheme.light(),
      routerConfig: router,
    );
  }
}
