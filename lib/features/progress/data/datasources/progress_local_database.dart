import 'package:path/path.dart';
import 'package:rutas_flutter/features/progress/data/datasources/level_reorder_migration.dart';
import 'package:sqflite/sqflite.dart';

class ProgressLocalDatabaseHelper {
  Database? _database;
  final int dbVersion = 13;

  Future<Database> getDatabase() async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    try {
      final dbPath = await getDatabasesPath();
      final String dbName = 'rutas_flutter_progress_v$dbVersion.db';

      return await openDatabase(
        join(dbPath, dbName),
        // v2: niveles reordenados (app 1.0.7). onUpgrade migra el progreso
        // existente; las instalaciones nuevas entran directo por onCreate.
        version: 2,
        onUpgrade: (db, oldVersion, newVersion) async {
          if (oldVersion < 2) {
            await LevelReorderMigration.migrateProgress(db);
          }
        },
        onCreate: (db, version) async {
          await db.execute('''
          CREATE TABLE progress (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              module TEXT NOT NULL,
              level_id INTEGER NOT NULL,
              topic_id TEXT NOT NULL,
              subtopic_id TEXT NOT NULL,
              score INTEGER NOT NULL
          );
        ''');
        },
      );
    } catch (e) {
      throw Exception('Error initializing progress database: $e');
    }
  }

  // Método para cerrar la base de datos (opcional)
  Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
