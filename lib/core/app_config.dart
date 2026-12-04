import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;

class AppConfig {
  String nameApp = 'RutaFlutter';

  /// Versión de la app (ej. "1.0.7") sincronizada con el campo `version:`
  /// de pubspec.yaml. Cambia sola en la UI cada vez que se actualiza el pubspec.
  String get versionApp => _appVersion;

  /// Número de compilación (ej. "7") sincronizado con pubspec.yaml.
  String get buildNumber => _buildNumber;

  static String _appVersion = const String.fromEnvironment(
    'FLUTTER_BUILD_NAME',
    defaultValue: '1.0.0',
  );

  static String _buildNumber = const String.fromEnvironment(
    'FLUTTER_BUILD_NUMBER',
    defaultValue: '1',
  );

  /// Lee la versión desde pubspec.yaml (incluido como asset).
  /// Se llama una vez en main() antes de runApp.
  static Future<void> loadVersionFromPubspec() async {
    try {
      final content = await rootBundle.loadString('pubspec.yaml');
      parseVersionFromPubspecContent(content);
    } catch (e) {
      debugPrint(
          '[AppConfig] No se pudo leer pubspec.yaml, usando versión $_appVersion: $e');
    }
  }

  /// Extrae el campo `version:` del contenido de un pubspec.yaml.
  @visibleForTesting
  static void parseVersionFromPubspecContent(String content) {
    final match =
        RegExp(r'^version:\s*([^\s#]+)', multiLine: true).firstMatch(content);
    if (match == null) return;

    final parts = match.group(1)!.trim().split('+');
    if (parts.first.isNotEmpty) _appVersion = parts.first;
    if (parts.length > 1 && parts[1].isNotEmpty) _buildNumber = parts[1];
  }
}
