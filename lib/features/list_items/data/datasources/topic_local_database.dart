import 'package:flutter/material.dart';
import 'package:rutas_flutter/features/level/data/datasources/level_local_database.dart';
import 'package:sqflite_common/sqlite_api.dart';

class TopicLocalDatabaseHelper {
  LevelLocalDatabaseHelper dbHelper = LevelLocalDatabaseHelper();

  Future<void> createTopicTable(Database db) async {
    await db.execute('''
      CREATE TABLE topic(
        id TEXT,
        module TEXT,
        level_id INTEGER,
        title TEXT,
        PRIMARY KEY (module, level_id, id), -- Clave primaria compuesta
        FOREIGN KEY (module, level_id) REFERENCES level(module, id) ON DELETE CASCADE
      );
    ''');

    await insertTopicsJr(db);
    await insertTopicsMid(db);
    await insertTopicsSr(db);
  }

  Future<void> insertTopicsJr(Database db) async {
    try {
      await _insertTopicsLevel1Jr(db);
      await _insertTopicsLevel2Jr(db);
      await _insertTopicsLevel3Jr(db);
      await _insertTopicsLevel4Jr(db);
      await _insertTopicsLevel5Jr(db);
      await _insertTopicsLevel6Jr(db);
      await _insertTopicsLevel7Jr(db);
      await _insertTopicsLevel8Jr(db);
      await _insertTopicsLevel9Jr(db);
      await _insertTopicsLevel10Jr(db);
      await _insertTopicsLevel11Jr(db);
      await _insertTopicsLevel12Jr(db);
    } catch (e) {
      debugPrint("Error inserting topics jr: $e");
    }
  }

  Future<void> insertTopicsMid(Database db) async {
    try {
      await _insertTopicsLevel1Mid(db);
      await _insertTopicsLevel2Mid(db);
      await _insertTopicsLevel3Mid(db);
      await _insertTopicsLevel4Mid(db);
      await _insertTopicsLevel5Mid(db);
      await _insertTopicsLevel6Mid(db);
      await _insertTopicsLevel7Mid(db);
      await _insertTopicsLevel8Mid(db);
      await _insertTopicsLevel9Mid(db);
      await _insertTopicsLevel10Mid(db);
      await _insertTopicsLevel11Mid(db);
      await _insertTopicsLevel12Mid(db);
      await _insertTopicsLevel13Mid(db);
    } catch (e) {
      debugPrint("Error inserting topics mid: $e");
    }
  }

  Future<void> insertTopicsSr(Database db) async {
    try {
      await _insertTopicsLevel1Sr(db);
      await _insertTopicsLevel2Sr(db);
      await _insertTopicsLevel3Sr(db);
      await _insertTopicsLevel4Sr(db);
      await _insertTopicsLevel5Sr(db);
      await _insertTopicsLevel6Sr(db);
      await _insertTopicsLevel7Sr(db);
      await _insertTopicsLevel8Sr(db);
      await _insertTopicsLevel9Sr(db);
    } catch (e) {
      debugPrint("Error inserting topics sr: $e");
    }
  }

  //TODO: NOS FALTA AGREGAR LOS SUBTOPIC PARTIENDO DE ESTE ARCHIVO DE DART que fue donde quedamoscon deepseek
  // se debe pasar el archivo de subtopic corregido y que deepseek complete respecto a este archivo

// ---- Jr

  Future<void> _insertTopicsLevel1Jr(db) async {
    await db.insert('topic', {
      'id': 't01l01',
      'module': 'Jr',
      'level_id': 1,
      'title': 'Variables',
    });

    await db.insert('topic', {
      'id': 't02l01', // topic 02 - level 1
      'module': 'Jr',
      'level_id': 1,
      'title': 'Tipos de datos incorporados',
    });

    await db.insert('topic', {
      'id': 't03l01', // topic 03 - level 1
      'module': 'Jr',
      'level_id': 1,
      'title': 'Funciones',
    });

    await db.insert('topic', {
      'id': 't04l01', // topic 04 - level 1
      'module': 'Jr',
      'level_id': 1,
      'title': 'Operadores',
    });

    await db.insert('topic', {
      'id': 't05l01', // topic 05 - level 1
      'module': 'Jr',
      'level_id': 1,
      'title': 'Sentencias de control de flujo',
    });
  }

  Future<void> _insertTopicsLevel3Jr(db) async {
    await db.insert('topic', {
      'id': 't01l03', // topic 01 - level 3
      'module': 'Jr',
      'level_id': 3,
      'title': 'Flutter CLI',
    });

    await db.insert('topic', {
      'id': 't02l03', // topic 02 - level 3
      'module': 'Jr',
      'level_id': 3,
      'title': 'VS Code',
    });

    await db.insert('topic', {
      'id': 't03l03', // topic 03 - level 3
      'module': 'Jr',
      'level_id': 3,
      'title': 'Android Studio',
    });

    await db.insert('topic', {
      'id': 't04l03', // topic 04 - level 3
      'module': 'Jr',
      'level_id': 3,
      'title': 'IntelliJ IDEA',
    });
  }

  Future<void> _insertTopicsLevel5Jr(db) async {
    await db.insert('topic', {
      'id': 't01l05', // topic 01 - level 5
      'module': 'Jr',
      'level_id': 5,
      'title': 'Widgets heredados',
    });

    await db.insert('topic', {
      'id': 't02l05', // topic 02 - level 5
      'module': 'Jr',
      'level_id': 5,
      'title': 'Widgets sin estado (Stateless)',
    });

    await db.insert('topic', {
      'id': 't03l05', // topic 03 - level 5
      'module': 'Jr',
      'level_id': 5,
      'title': 'Widgets con estado (Stateful)',
    });

    await db.insert('topic', {
      'id': 't04l05', // topic 04 - level 5
      'module': 'Jr',
      'level_id': 5,
      'title': 'Widgets con estilos',
    });

    await db.insert('topic', {
      'id': 't05l05', // topic 05 - level 5
      'module': 'Jr',
      'level_id': 5,
      'title': 'Widgets Material',
    });

    await db.insert('topic', {
      'id': 't06l05', // topic 06 - level 5
      'module': 'Jr',
      'level_id': 5,
      'title': 'Widgets Cupertino',
    });
  }

  Future<void> _insertTopicsLevel7Jr(db) async {
    await db.insert('topic', {
      'id': 't01l07', // topic 01 - level 7
      'module': 'Jr',
      'level_id': 7,
      'title': 'Fuentes',
    });

    await db.insert('topic', {
      'id': 't02l07', // topic 02 - level 7
      'module': 'Jr',
      'level_id': 7,
      'title': 'Imágenes',
    });

    await db.insert('topic', {
      'id': 't03l07', // topic 03 - level 7
      'module': 'Jr',
      'level_id': 7,
      'title': 'Otros tipos de archivos',
    });
  }

  Future<void> _insertTopicsLevel4Jr(db) async {
    await db.insert('topic', {
      'id': 't01l04', // topic 01 - level 4
      'module': 'Jr',
      'level_id': 4,
      'title': 'Git',
    });

    await db.insert('topic', {
      'id': 't02l04', // topic 02 - level 4
      'module': 'Jr',
      'level_id': 4,
      'title': 'GitHub',
    });
  }

  Future<void> _insertTopicsLevel10Jr(db) async {
    await db.insert('topic', {
      'id': 't01l10', // topic 01 - level 10
      'module': 'Jr',
      'level_id': 10,
      'title': 'SQLite',
    });

    await db.insert('topic', {
      'id': 't02l10', // topic 02 - level 10
      'module': 'Jr',
      'level_id': 10,
      'title': 'Shared Preferences',
    });
  }

  Future<void> _insertTopicsLevel2Jr(db) async {
    await db.insert('topic', {
      'id': 't01l02', // topic 01 - level 2
      'module': 'Jr',
      'level_id': 2,
      'title': 'Introducción a la POO',
    });

    await db.insert('topic', {
      'id': 't02l02', // topic 02 - level 2
      'module': 'Jr',
      'level_id': 2,
      'title': 'Clases y objetos',
    });

    await db.insert('topic', {
      'id': 't03l02', // topic 03 - level 2
      'module': 'Jr',
      'level_id': 2,
      'title': 'Pilares de la POO',
    });

    await db.insert('topic', {
      'id': 't04l02', // topic 04 - level 2
      'module': 'Jr',
      'level_id': 2,
      'title': 'Ejemplos y casos de uso',
    });
  }

  Future<void> _insertTopicsLevel11Jr(db) async {
    await db.insert('topic', {
      'id': 't01l11', // topic 01 - level 11
      'module': 'Jr',
      'level_id': 11,
      'title': 'Pruebas de widgets',
    });

    await db.insert('topic', {
      'id': 't02l11', // topic 02 - level 11
      'module': 'Jr',
      'level_id': 11,
      'title': 'Pruebas unitarias',
    });
  }

  Future<void> _insertTopicsLevel12Jr(db) async {
    await db.insert('topic', {
      'id': 't01l12', // topic 01 - level 12
      'module': 'Jr',
      'level_id': 12,
      'title': 'App Store',
    });

    await db.insert('topic', {
      'id': 't02l12', // topic 02 - level 12
      'module': 'Jr',
      'level_id': 12,
      'title': 'Play Store',
    });
  }

// ---- Mid

  Future<void> _insertTopicsLevel4Mid(db) async {
    await db.insert('topic', {
      'id': 't01l04', // topic 01 - level 4
      'module': 'Mid',
      'level_id': 4,
      'title': 'Introducción a Riverpod',
    });

    await db.insert('topic', {
      'id': 't02l04', // topic 02 - level 4
      'module': 'Mid',
      'level_id': 4,
      'title': 'Tipos de providers',
    });

    await db.insert('topic', {
      'id': 't03l04', // topic 03 - level 4
      'module': 'Mid',
      'level_id': 4,
      'title': 'Notificar cambios de estado',
    });

    await db.insert('topic', {
      'id': 't04l04', // topic 04 - level 4
      'module': 'Mid',
      'level_id': 4,
      'title': 'Ejemplos prácticos y casos de uso',
    });
  }

  Future<void> _insertTopicsLevel1Mid(db) async {
    await db.insert('topic', {
      'id': 't01l01', // topic 01 - level 1
      'module': 'Mid',
      'level_id': 1,
      'title': 'Streams',
    });

    await db.insert('topic', {
      'id': 't02l01', // topic 02 - level 1
      'module': 'Mid',
      'level_id': 1,
      'title': 'Futures',
    });
  }

  Future<void> _insertTopicsLevel2Mid(db) async {
    await db.insert('topic', {
      'id': 't01l02', // topic 01 - level 2
      'module': 'Mid',
      'level_id': 2,
      'title': 'Principios SOLID',
    });

    await db.insert('topic', {
      'id': 't02l02', // topic 02 - level 2
      'module': 'Mid',
      'level_id': 2,
      'title': 'Patrones de diseño',
    });
  }

  Future<void> _insertTopicsLevel7Mid(db) async {
    await db.insert('topic', {
      'id': 't01l07', // topic 01 - level 7
      'module': 'Mid',
      'level_id': 7,
      'title': 'Serialización y deserialización JSON',
    });

    await db.insert('topic', {
      'id': 't02l07', // topic 02 - level 7
      'module': 'Mid',
      'level_id': 7,
      'title': 'APIs RESTful',
    });
  }

  Future<void> _insertTopicsLevel8Mid(db) async {
    await db.insert('topic', {
      'id': 't01l08', // topic 01 - level 8
      'module': 'Mid',
      'level_id': 8,
      'title': 'Firestore',
    });

    await db.insert('topic', {
      'id': 't02l08', // topic 02 - level 8
      'module': 'Mid',
      'level_id': 8,
      'title': 'Autenticación',
    });

    await db.insert('topic', {
      'id': 't03l08', // topic 03 - level 8
      'module': 'Mid',
      'level_id': 8,
      'title': 'Notificaciones push',
    });

    await db.insert('topic', {
      'id': 't04l08', // topic 04 - level 8
      'module': 'Mid',
      'level_id': 8,
      'title': 'Configuración remota',
    });

    await db.insert('topic', {
      'id': 't05l08', // topic 05 - level 8
      'module': 'Mid',
      'level_id': 8,
      'title': 'Cloud Functions',
    });
  }

  Future<void> _insertTopicsLevel5Mid(db) async {
    await db.insert('topic', {
      'id': 't01l05', // topic 01 - level 5
      'module': 'Mid',
      'level_id': 5,
      'title': 'Provider',
    });

    await db.insert('topic', {
      'id': 't02l05', // topic 02 - level 5
      'module': 'Mid',
      'level_id': 5,
      'title': 'Riverpod',
    });

    await db.insert('topic', {
      'id': 't03l05', // topic 03 - level 5
      'module': 'Mid',
      'level_id': 5,
      'title': 'BLoC',
    });

    await db.insert('topic', {
      'id': 't04l05', // topic 04 - level 5
      'module': 'Mid',
      'level_id': 5,
      'title': 'GetX',
    });
  }

  Future<void> _insertTopicsLevel10Mid(db) async {
    await db.insert('topic', {
      'id': 't01l10', // topic 01 - level 10
      'module': 'Mid',
      'level_id': 10,
      'title': 'Hero',
    });

    await db.insert('topic', {
      'id': 't02l10', // topic 02 - level 10
      'module': 'Mid',
      'level_id': 10,
      'title': 'Opacidad',
    });

    await db.insert('topic', {
      'id': 't03l10', // topic 03 - level 10
      'module': 'Mid',
      'level_id': 10,
      'title': 'Controlador de animaciones',
    });

    await db.insert('topic', {
      'id': 't04l10', // topic 04 - level 10
      'module': 'Mid',
      'level_id': 10,
      'title': 'Constructor animado',
    });

    await db.insert('topic', {
      'id': 't05l10', // topic 05 - level 10
      'module': 'Mid',
      'level_id': 10,
      'title': 'Widget animado',
    });
  }

  Future<void> _insertTopicsLevel6Mid(db) async {
    await db.insert('topic', {
      'id': 't01l06', // topic 01 - level 6
      'module': 'Mid',
      'level_id': 6,
      'title': 'RxDart',
    });
  }

  Future<void> _insertTopicsLevel13Mid(db) async {
    await db.insert('topic', {
      'id': 't01l13', // topic 01 - level 13
      'module': 'Mid',
      'level_id': 13,
      'title': 'Fastlane',
    });

    await db.insert('topic', {
      'id': 't02l13', // topic 02 - level 13
      'module': 'Mid',
      'level_id': 13,
      'title': 'Codemagic',
    });

    await db.insert('topic', {
      'id': 't03l13', // topic 03 - level 13
      'module': 'Mid',
      'level_id': 13,
      'title': 'Bitrise',
    });

    await db.insert('topic', {
      'id': 't04l13', // topic 04 - level 13
      'module': 'Mid',
      'level_id': 13,
      'title': 'GitHub Actions',
    });

    await db.insert('topic', {
      'id': 't05l13', // topic 05 - level 13
      'module': 'Mid',
      'level_id': 13,
      'title': 'Firebase App Distribution',
    });
  }

  Future<void> _insertTopicsLevel12Mid(db) async {
    await db.insert('topic', {
      'id': 't01l12', // topic 01 - level 12
      'module': 'Mid',
      'level_id': 12,
      'title': 'Flutter Inspector',
    });

    await db.insert('topic', {
      'id': 't02l12', // topic 02 - level 12
      'module': 'Mid',
      'level_id': 12,
      'title': 'Flutter Outline',
    });

    await db.insert('topic', {
      'id': 't03l12', // topic 03 - level 12
      'module': 'Mid',
      'level_id': 12,
      'title': 'Asignación de memoria',
    });
  }

// ---- Sr

  Future<void> _insertTopicsLevel5Sr(db) async {
    await db.insert('topic', {
      'id': 't01l05', // topic 01 - level 5
      'module': 'Sr',
      'level_id': 5,
      'title': 'Web Sockets',
    });

    await db.insert('topic', {
      'id': 't02l05', // topic 02 - level 5
      'module': 'Sr',
      'level_id': 5,
      'title': 'GraphQL',
    });
  }

  Future<void> _insertTopicsLevel6Sr(db) async {
    await db.insert('topic', {
      'id': 't01l06', // topic 01 - level 6
      'module': 'Sr',
      'level_id': 6,
      'title': 'Firestore (implementaciones avanzadas)',
    });

    await db.insert('topic', {
      'id': 't02l06', // topic 02 - level 6
      'module': 'Sr',
      'level_id': 6,
      'title': 'Cloud Functions (optimización y seguridad)',
    });
  }

  Future<void> _insertTopicsLevel3Sr(db) async {
    await db.insert('topic', {
      'id': 't01l03', // topic 01 - level 3
      'module': 'Sr',
      'level_id': 3,
      'title': 'Animaciones curvas',
    });
  }

  Future<void> _insertTopicsLevel1Sr(db) async {
    await db.insert('topic', {
      'id': 't01l01', // topic 01 - level 1
      'module': 'Sr',
      'level_id': 1,
      'title': 'Render Objects',
    });

    await db.insert('topic', {
      'id': 't02l01', // topic 02 - level 1
      'module': 'Sr',
      'level_id': 1,
      'title': '3 Árboles (3 Trees)',
    });

    await db.insert('topic', {
      'id': 't03l01', // topic 03 - level 1
      'module': 'Sr',
      'level_id': 1,
      'title': 'Inmutabilidad',
    });
  }

  Future<void> _insertTopicsLevel8Sr(db) async {
    await db.insert('topic', {
      'id': 't01l08', // topic 01 - level 8
      'module': 'Sr',
      'level_id': 8,
      'title': 'Directrices y protocolos avanzados',
    });
  }

  Future<void> _insertTopicsLevel9Sr(db) async {
    await db.insert('topic', {
      'id': 't01l09', // topic 01 - level 9
      'module': 'Sr',
      'level_id': 9,
      'title': 'Segment',
    });

    await db.insert('topic', {
      'id': 't02l09', // topic 02 - level 9
      'module': 'Sr',
      'level_id': 9,
      'title': 'Mix Panel',
    });

    await db.insert('topic', {
      'id': 't03l09', // topic 03 - level 9
      'module': 'Sr',
      'level_id': 9,
      'title': 'Firebase Analytics',
    });

    await db.insert('topic', {
      'id': 't04l09', // topic 04 - level 9
      'module': 'Sr',
      'level_id': 9,
      'title': 'Google Analytics',
    });
  }

// ---- Jr nivel 6 (nuevo)

  Future<void> _insertTopicsLevel6Jr(db) async {
    await db.insert('topic', {
      'id': 't01l06', // topic 01 - level 06
      'module': 'Jr',
      'level_id': 6,
      'title': 'Row, Column y Stack',
    });

    await db.insert('topic', {
      'id': 't02l06', // topic 02 - level 06
      'module': 'Jr',
      'level_id': 6,
      'title': 'Listas y cuadrículas',
    });

    await db.insert('topic', {
      'id': 't03l06', // topic 03 - level 06
      'module': 'Jr',
      'level_id': 6,
      'title': 'Diseño responsivo',
    });
  }

// ---- Jr nivel 8 (nuevo)

  Future<void> _insertTopicsLevel8Jr(db) async {
    await db.insert('topic', {
      'id': 't01l08', // topic 01 - level 08
      'module': 'Jr',
      'level_id': 8,
      'title': 'Navigator',
    });

    await db.insert('topic', {
      'id': 't02l08', // topic 02 - level 08
      'module': 'Jr',
      'level_id': 8,
      'title': 'Pasar datos entre pantallas',
    });

    await db.insert('topic', {
      'id': 't03l08', // topic 03 - level 08
      'module': 'Jr',
      'level_id': 8,
      'title': 'Diálogos y hojas',
    });
  }

// ---- Jr nivel 9 (nuevo)

  Future<void> _insertTopicsLevel9Jr(db) async {
    await db.insert('topic', {
      'id': 't01l09', // topic 01 - level 09
      'module': 'Jr',
      'level_id': 9,
      'title': 'Campos de texto',
    });

    await db.insert('topic', {
      'id': 't02l09', // topic 02 - level 09
      'module': 'Jr',
      'level_id': 9,
      'title': 'Formularios y validación',
    });

    await db.insert('topic', {
      'id': 't03l09', // topic 03 - level 09
      'module': 'Jr',
      'level_id': 9,
      'title': 'Controles e interacción',
    });
  }

// ---- Mid nivel 3 (nuevo)

  Future<void> _insertTopicsLevel3Mid(db) async {
    await db.insert('topic', {
      'id': 't01l03', // topic 01 - level 03
      'module': 'Mid',
      'level_id': 3,
      'title': 'Capas de Clean Architecture',
    });

    await db.insert('topic', {
      'id': 't02l03', // topic 02 - level 03
      'module': 'Mid',
      'level_id': 3,
      'title': 'Repositorios y casos de uso',
    });

    await db.insert('topic', {
      'id': 't03l03', // topic 03 - level 03
      'module': 'Mid',
      'level_id': 3,
      'title': 'Inyección de dependencias',
    });
  }

// ---- Mid nivel 9 (nuevo)

  Future<void> _insertTopicsLevel9Mid(db) async {
    await db.insert('topic', {
      'id': 't01l09', // topic 01 - level 09
      'module': 'Mid',
      'level_id': 9,
      'title': 'Introducción a go_router',
    });

    await db.insert('topic', {
      'id': 't02l09', // topic 02 - level 09
      'module': 'Mid',
      'level_id': 9,
      'title': 'Rutas y parámetros',
    });

    await db.insert('topic', {
      'id': 't03l09', // topic 03 - level 09
      'module': 'Mid',
      'level_id': 9,
      'title': 'Navegación avanzada',
    });
  }

// ---- Mid nivel 11 (nuevo)

  Future<void> _insertTopicsLevel11Mid(db) async {
    await db.insert('topic', {
      'id': 't01l11', // topic 01 - level 11
      'module': 'Mid',
      'level_id': 11,
      'title': 'Internacionalización (i18n)',
    });

    await db.insert('topic', {
      'id': 't02l11', // topic 02 - level 11
      'module': 'Mid',
      'level_id': 11,
      'title': 'Formatos regionales',
    });

    await db.insert('topic', {
      'id': 't03l11', // topic 03 - level 11
      'module': 'Mid',
      'level_id': 11,
      'title': 'Accesibilidad',
    });
  }

// ---- Sr nivel 2 (nuevo)

  Future<void> _insertTopicsLevel2Sr(db) async {
    await db.insert('topic', {
      'id': 't01l02', // topic 01 - level 02
      'module': 'Sr',
      'level_id': 2,
      'title': 'Reconstrucciones eficientes',
    });

    await db.insert('topic', {
      'id': 't02l02', // topic 02 - level 02
      'module': 'Sr',
      'level_id': 2,
      'title': 'Optimización del renderizado',
    });

    await db.insert('topic', {
      'id': 't03l02', // topic 03 - level 02
      'module': 'Sr',
      'level_id': 2,
      'title': 'Concurrencia y medición',
    });
  }

// ---- Sr nivel 4 (nuevo)

  Future<void> _insertTopicsLevel4Sr(db) async {
    await db.insert('topic', {
      'id': 't01l04', // topic 01 - level 04
      'module': 'Sr',
      'level_id': 4,
      'title': 'Platform Channels',
    });

    await db.insert('topic', {
      'id': 't02l04', // topic 02 - level 04
      'module': 'Sr',
      'level_id': 4,
      'title': 'Pigeon y FFI',
    });

    await db.insert('topic', {
      'id': 't03l04', // topic 03 - level 04
      'module': 'Sr',
      'level_id': 4,
      'title': 'Plugins y vistas nativas',
    });
  }

// ---- Sr nivel 7 (nuevo)

  Future<void> _insertTopicsLevel7Sr(db) async {
    await db.insert('topic', {
      'id': 't01l07', // topic 01 - level 07
      'module': 'Sr',
      'level_id': 7,
      'title': 'Almacenamiento seguro',
    });

    await db.insert('topic', {
      'id': 't02l07', // topic 02 - level 07
      'module': 'Sr',
      'level_id': 7,
      'title': 'Protección del código',
    });

    await db.insert('topic', {
      'id': 't03l07', // topic 03 - level 07
      'module': 'Sr',
      'level_id': 7,
      'title': 'Comunicación segura',
    });
  }
}
