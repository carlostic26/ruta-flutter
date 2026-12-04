import 'package:sqflite/sqflite.dart';

/// Migra el progreso guardado a la nueva cronología de niveles (v1.0.7).
///
/// Los niveles se reordenaron y se agregaron niveles nuevos, así que el número
/// de nivel de cada registro y el sufijo `lNN` de los IDs de tema y subtema
/// (ej: `s02t01l07` -> `s02t01l02`) deben actualizarse para que el progreso
/// del usuario siga apuntando al mismo contenido.
class LevelReorderMigration {
  /// Nivel anterior -> nivel nuevo, por módulo.
  static const Map<String, Map<int, int>> oldToNewLevel = {
    'Jr': {1: 1, 7: 2, 2: 3, 5: 4, 3: 5, 4: 7, 6: 10, 8: 11, 9: 12},
    'Mid': {2: 1, 3: 2, 1: 4, 6: 5, 8: 6, 4: 7, 5: 8, 7: 10, 10: 12, 9: 13},
    'Sr': {4: 1, 3: 3, 1: 5, 2: 6, 5: 8, 6: 9},
  };

  static final RegExp _levelSuffix = RegExp(r'l\d{2}$');

  static Future<void> migrateProgress(DatabaseExecutor db) async {
    final rows = await db.query('progress');

    for (final row in rows) {
      final module = row['module'] as String;
      final oldLevel = row['level_id'] as int;
      final newLevel = oldToNewLevel[module]?[oldLevel];
      if (newLevel == null || newLevel == oldLevel) continue;

      await db.update(
        'progress',
        {
          'level_id': newLevel,
          'topic_id': _remapId(row['topic_id'] as String, newLevel),
          'subtopic_id': _remapId(row['subtopic_id'] as String, newLevel),
        },
        where: 'id = ?',
        whereArgs: [row['id']],
      );
    }
  }

  static String _remapId(String id, int newLevel) =>
      id.replaceFirst(_levelSuffix, 'l${newLevel.toString().padLeft(2, '0')}');
}
