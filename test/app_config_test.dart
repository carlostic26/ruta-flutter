import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rutas_flutter/core/app_config.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('extrae versión y build del campo version del pubspec', () {
    AppConfig.parseVersionFromPubspecContent(
        'name: rutas_flutter\nversion: 2.3.4+15 # comentario\n');

    expect(AppConfig().versionApp, '2.3.4');
    expect(AppConfig().buildNumber, '15');
  });

  test('lee la versión real del pubspec.yaml incluido como asset', () async {
    await AppConfig.loadVersionFromPubspec();
    final pubspec = await rootBundle.loadString('pubspec.yaml');

    expect(pubspec, contains('version: ${AppConfig().versionApp}+'));
  });
}
