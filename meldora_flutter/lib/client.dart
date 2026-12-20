import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:meldora_client/meldora_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Default Serverpod Cloud API endpoint for production builds.
const String productionApiUrl = 'https://meldora.api.serverpod.space/';

/// Resolves the Serverpod API URL cleanly per environment:
/// 1. Explicit `--dart-define=SERVER_URL=<url>` always wins (used by App Studio,
///    emulators e.g. `http://10.0.2.2:8085`, LAN devices, or custom hosts).
/// 2. `--dart-define=APP_ENV=production` (or `prod`) selects [productionApiUrl].
/// 3. `--dart-define=APP_ENV=development` (or `dev`/`local`) uses
///    `assets/config.json` (currently `http://localhost:8085`).
/// 4. With no `APP_ENV` override:
///    - Web and debug/profile builds call `getServerUrl()`, which reads
///      `assets/config.json` (served dynamically by Serverpod Cloud on web, and
///      pointing to `http://localhost:8085` locally).
///    - Non-web release builds default to [productionApiUrl].
Future<String> resolveServerUrl({
  String serverUrlOverride = const String.fromEnvironment('SERVER_URL'),
  String appEnv = const String.fromEnvironment('APP_ENV'),
  bool? isRelease,
  bool? isWeb,
  Future<String> Function() configUrlLoader = getServerUrl,
}) async {
  if (serverUrlOverride.isNotEmpty) {
    return serverUrlOverride;
  }

  final env = appEnv.trim().toLowerCase();
  if (env == 'production' || env == 'prod') {
    return productionApiUrl;
  }
  if (env == 'development' || env == 'dev' || env == 'local') {
    return configUrlLoader();
  }

  final release = isRelease ?? kReleaseMode;
  final web = isWeb ?? kIsWeb;
  if (release && !web) {
    return productionApiUrl;
  }

  final url = await configUrlLoader();
  if (release && url.contains('localhost')) {
    return productionApiUrl;
  }
  return url;
}

final Future<String> serverUrl = resolveServerUrl();

/// Global Serverpod client used across MELDORA.
late final Client client;

Future<void> initializeClient() async {
  client = Client(await serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  unawaited(client.auth.initialize());
}
