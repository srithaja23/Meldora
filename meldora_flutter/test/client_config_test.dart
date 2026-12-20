import 'package:flutter_test/flutter_test.dart';
import 'package:meldora/client.dart';

void main() {
  group('resolveServerUrl', () {
    test('uses explicit SERVER_URL override first', () async {
      final url = await resolveServerUrl(
        serverUrlOverride: 'http://10.0.2.2:8085/',
        appEnv: 'production',
        isRelease: true,
        isWeb: false,
        configUrlLoader: () async => 'http://localhost:8085',
      );
      expect(url, 'http://10.0.2.2:8085/');
    });

    test('uses production cloud URL when APP_ENV=production', () async {
      final url = await resolveServerUrl(
        serverUrlOverride: '',
        appEnv: 'production',
        isRelease: false,
        isWeb: true,
        configUrlLoader: () async => 'http://localhost:8085',
      );
      expect(url, productionApiUrl);
    });

    test('preserves local config when APP_ENV=development', () async {
      final url = await resolveServerUrl(
        serverUrlOverride: '',
        appEnv: 'development',
        isRelease: true,
        isWeb: false,
        configUrlLoader: () async => 'http://localhost:8085',
      );
      expect(url, 'http://localhost:8085');
    });

    test('defaults non-web release builds to production cloud URL', () async {
      final url = await resolveServerUrl(
        serverUrlOverride: '',
        appEnv: '',
        isRelease: true,
        isWeb: false,
        configUrlLoader: () async => 'http://localhost:8085',
      );
      expect(url, productionApiUrl);
    });

    test('uses hosted web config when non-localhost in release web', () async {
      final url = await resolveServerUrl(
        serverUrlOverride: '',
        appEnv: '',
        isRelease: true,
        isWeb: true,
        configUrlLoader: () async => 'https://meldora.api.serverpod.space',
      );
      expect(url, 'https://meldora.api.serverpod.space');
    });

    test('falls back to production cloud URL if release web gets localhost', () async {
      final url = await resolveServerUrl(
        serverUrlOverride: '',
        appEnv: '',
        isRelease: true,
        isWeb: true,
        configUrlLoader: () async => 'http://localhost:8085',
      );
      expect(url, productionApiUrl);
    });

    test('uses local config in debug mode', () async {
      final url = await resolveServerUrl(
        serverUrlOverride: '',
        appEnv: '',
        isRelease: false,
        isWeb: true,
        configUrlLoader: () async => 'http://localhost:8085',
      );
      expect(url, 'http://localhost:8085');
    });
  });
}
