import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'database_constants.dart';
import 'seed/seed_data.dart';

/// Owns the SQLite database file (`safely.db`), schema creation, migrations,
/// foreign-key enforcement and initial seed data.
///
/// Tests can inject [databaseFactoryFfi] and a temporary file path.
class AppDatabase {
  AppDatabase({
    DatabaseFactory? databaseFactoryOverride,
    String? databasePathOverride,
    this.databaseName = DbConstants.databaseName,
    this.version = DbConstants.databaseVersion,
  })  : _factoryOverride = databaseFactoryOverride,
        _pathOverride = databasePathOverride;

  /// Shared default instance used in production.
  static final AppDatabase instance = AppDatabase();

  final DatabaseFactory? _factoryOverride;
  final String? _pathOverride;
  final String databaseName;
  final int version;

  Database? _database;
  Future<Database>? _opening;

  

  Future<Database> get database {
    final existing = _database;
    if (existing != null && existing.isOpen) return Future.value(existing);
    return _opening ??= _open().then((db) {
      _database = db;
      return db;
    }).catchError((Object error) {
      _opening = null;
      throw error;
    });
  }

  Future<String> get resolvedPath async {
    final pOverride = _pathOverride;
    if (pOverride != null) return pOverride;
    final factory = _factoryOverride ?? databaseFactory;
    final baseDir = await factory.getDatabasesPath();
    return p.join(baseDir, databaseName);
  }

  Future<Database> _open() async {
    final factory = _factoryOverride ?? databaseFactory;
    final path = await resolvedPath;
    return factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: version,
        onConfigure: _onConfigure,
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
        onOpen: _onOpen,
      ),
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    await createSchemaV2(db);
    await SeedData.seedAll(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      final topicCols =
          await db.rawQuery('PRAGMA table_info(${DbConstants.tableTopics})');
      final hasLastReviewed =
          topicCols.any((row) => row['name'] == 'last_reviewed');
      if (!hasLastReviewed) {
        await db.execute(
          "ALTER TABLE ${DbConstants.tableTopics} "
          "ADD COLUMN last_reviewed TEXT NOT NULL DEFAULT '2026-12-01'",
        );
      }

      // v2 renames learning_progress.is_completed -> completed and quiz_results.created_at -> completed_at
      final progressCols =
          await db.rawQuery('PRAGMA table_info(${DbConstants.tableLearningProgress})');
      final hasIsCompleted = progressCols.any((row) => row['name'] == 'is_completed');
      final hasCompleted = progressCols.any((row) => row['name'] == 'completed');
      if (hasIsCompleted && !hasCompleted) {
        await db.execute('ALTER TABLE ${DbConstants.tableLearningProgress} RENAME TO ${DbConstants.tableLearningProgress}_old');
        await db.execute('''
          CREATE TABLE ${DbConstants.tableLearningProgress} (
            topic_id INTEGER PRIMARY KEY REFERENCES ${DbConstants.tableTopics}(id) ON DELETE CASCADE,
            completed INTEGER NOT NULL DEFAULT 1 CHECK (completed IN (0, 1)),
            completed_at TEXT NOT NULL
          )
        ''');
        await db.execute('''
          INSERT INTO ${DbConstants.tableLearningProgress}(topic_id, completed, completed_at)
          SELECT topic_id, is_completed, completed_at FROM ${DbConstants.tableLearningProgress}_old
        ''');
        await db.execute('DROP TABLE ${DbConstants.tableLearningProgress}_old');
      }

      final resultCols = await db.rawQuery('PRAGMA table_info(${DbConstants.tableQuizResults})');
      final hasCreatedAt = resultCols.any((row) => row['name'] == 'created_at');
      final hasCompletedAt = resultCols.any((row) => row['name'] == 'completed_at');
      if (hasCreatedAt && !hasCompletedAt) {
        await db.execute('ALTER TABLE ${DbConstants.tableQuizResults} RENAME TO ${DbConstants.tableQuizResults}_old');
        await db.execute('''
          CREATE TABLE ${DbConstants.tableQuizResults} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            category_slug TEXT NOT NULL,
            score INTEGER NOT NULL CHECK (score >= 0),
            total_questions INTEGER NOT NULL CHECK (total_questions > 0),
            percentage REAL NOT NULL CHECK (percentage >= 0 AND percentage <= 100),
            completed_at TEXT NOT NULL,
            CHECK (score <= total_questions)
          )
        ''');
        await db.execute('''
          INSERT INTO ${DbConstants.tableQuizResults}(id, category_slug, score, total_questions, percentage, completed_at)
          SELECT id,
                 COALESCE((SELECT c.slug FROM ${DbConstants.tableCategories} c WHERE c.id = r.category_id), 'mixed'),
                 score,
                 total_questions,
                 CASE WHEN total_questions > 0 THEN (score * 100.0 / total_questions) ELSE 0 END,
                 created_at
          FROM ${DbConstants.tableQuizResults}_old r
        ''');
        await db.execute('DROP TABLE ${DbConstants.tableQuizResults}_old');
      }

      await createIndexes(db);
    }
    await SeedData.seedAll(db);
  }

  Future<void> _onOpen(Database db) async {
    await SeedData.ensureSeeded(db);
  }

  /// Creates all tables, constraints and indexes for schema version 2.
  static Future<void> createSchemaV2(DatabaseExecutor db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DbConstants.tableCategories} (
        id INTEGER PRIMARY KEY,
        slug TEXT NOT NULL UNIQUE,
        name_en TEXT NOT NULL CHECK (length(trim(name_en)) > 0),
        name_ta TEXT NOT NULL CHECK (length(trim(name_ta)) > 0),
        tagline_en TEXT NOT NULL,
        tagline_ta TEXT NOT NULL,
        icon_key TEXT NOT NULL,
        color_hex TEXT NOT NULL,
        sort_order INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DbConstants.tableTopics} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category_id INTEGER NOT NULL REFERENCES ${DbConstants.tableCategories}(id) ON DELETE CASCADE,
        slug TEXT NOT NULL UNIQUE,
        title_en TEXT NOT NULL CHECK (length(trim(title_en)) > 0),
        title_ta TEXT NOT NULL CHECK (length(trim(title_ta)) > 0),
        summary_en TEXT NOT NULL,
        summary_ta TEXT NOT NULL,
        rights_en_json TEXT NOT NULL,
        rights_ta_json TEXT NOT NULL,
        example_en TEXT NOT NULL,
        example_ta TEXT NOT NULL,
        actions_en_json TEXT NOT NULL,
        actions_ta_json TEXT NOT NULL,
        precautions_en_json TEXT NOT NULL,
        precautions_ta_json TEXT NOT NULL,
        references_json TEXT NOT NULL,
        keywords_en TEXT NOT NULL,
        keywords_ta TEXT NOT NULL,
        featured INTEGER NOT NULL DEFAULT 0 CHECK (featured IN (0, 1)),
        last_reviewed TEXT NOT NULL DEFAULT '2026-12-01'
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DbConstants.tableBookmarks} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        topic_id INTEGER NOT NULL UNIQUE REFERENCES ${DbConstants.tableTopics}(id) ON DELETE CASCADE,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DbConstants.tableQuizQuestions} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category_id INTEGER NOT NULL REFERENCES ${DbConstants.tableCategories}(id) ON DELETE CASCADE,
        slug TEXT NOT NULL UNIQUE,
        question_en TEXT NOT NULL CHECK (length(trim(question_en)) > 0),
        question_ta TEXT NOT NULL CHECK (length(trim(question_ta)) > 0),
        opt1_en TEXT NOT NULL,
        opt2_en TEXT NOT NULL,
        opt3_en TEXT NOT NULL,
        opt4_en TEXT NOT NULL,
        opt1_ta TEXT NOT NULL,
        opt2_ta TEXT NOT NULL,
        opt3_ta TEXT NOT NULL,
        opt4_ta TEXT NOT NULL,
        correct_index INTEGER NOT NULL CHECK (correct_index BETWEEN 0 AND 3),
        explanation_en TEXT NOT NULL,
        explanation_ta TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DbConstants.tableQuizResults} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category_slug TEXT NOT NULL,
        score INTEGER NOT NULL CHECK (score >= 0),
        total_questions INTEGER NOT NULL CHECK (total_questions > 0),
        percentage REAL NOT NULL CHECK (percentage >= 0 AND percentage <= 100),
        completed_at TEXT NOT NULL,
        CHECK (score <= total_questions)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DbConstants.tableLearningProgress} (
        topic_id INTEGER PRIMARY KEY REFERENCES ${DbConstants.tableTopics}(id) ON DELETE CASCADE,
        completed INTEGER NOT NULL DEFAULT 1 CHECK (completed IN (0, 1)),
        completed_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DbConstants.tableSafetyTips} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category_id INTEGER NOT NULL REFERENCES ${DbConstants.tableCategories}(id) ON DELETE CASCADE,
        slug TEXT NOT NULL UNIQUE,
        tip_en TEXT NOT NULL CHECK (length(trim(tip_en)) > 0),
        tip_ta TEXT NOT NULL CHECK (length(trim(tip_ta)) > 0)
      )
    ''');

    await createIndexes(db);
  }

  static Future<void> createIndexes(DatabaseExecutor db) async {
    final statements = <String>[
      'CREATE INDEX IF NOT EXISTS idx_topics_category ON ${DbConstants.tableTopics}(category_id)',
      'CREATE INDEX IF NOT EXISTS idx_topics_title_en ON ${DbConstants.tableTopics}(title_en)',
      'CREATE INDEX IF NOT EXISTS idx_topics_title_ta ON ${DbConstants.tableTopics}(title_ta)',
      'CREATE INDEX IF NOT EXISTS idx_topics_last_reviewed ON ${DbConstants.tableTopics}(last_reviewed)',
      'CREATE INDEX IF NOT EXISTS idx_bookmarks_created ON ${DbConstants.tableBookmarks}(created_at DESC)',
      'CREATE INDEX IF NOT EXISTS idx_quiz_questions_category ON ${DbConstants.tableQuizQuestions}(category_id)',
      'CREATE INDEX IF NOT EXISTS idx_quiz_results_completed ON ${DbConstants.tableQuizResults}(completed_at DESC)',
      'CREATE INDEX IF NOT EXISTS idx_quiz_results_category ON ${DbConstants.tableQuizResults}(category_slug)',
      'CREATE INDEX IF NOT EXISTS idx_safety_tips_category ON ${DbConstants.tableSafetyTips}(category_id)',
    ];
    for (final sql in statements) {
      await db.execute(sql);
    }
  }

  /// Version 1 schema used by migration tests (before `last_reviewed` existed).
  static Future<void> createSchemaV1ForTesting(DatabaseExecutor db) async {
    await db.execute('''
      CREATE TABLE ${DbConstants.tableCategories} (
        id INTEGER PRIMARY KEY,
        slug TEXT NOT NULL UNIQUE,
        name_en TEXT NOT NULL,
        name_ta TEXT NOT NULL,
        tagline_en TEXT NOT NULL,
        tagline_ta TEXT NOT NULL,
        icon_key TEXT NOT NULL,
        color_hex TEXT NOT NULL,
        sort_order INTEGER NOT NULL DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE ${DbConstants.tableTopics} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category_id INTEGER NOT NULL REFERENCES ${DbConstants.tableCategories}(id) ON DELETE CASCADE,
        slug TEXT NOT NULL UNIQUE,
        title_en TEXT NOT NULL,
        title_ta TEXT NOT NULL,
        summary_en TEXT NOT NULL,
        summary_ta TEXT NOT NULL,
        rights_en_json TEXT NOT NULL,
        rights_ta_json TEXT NOT NULL,
        example_en TEXT NOT NULL,
        example_ta TEXT NOT NULL,
        actions_en_json TEXT NOT NULL,
        actions_ta_json TEXT NOT NULL,
        precautions_en_json TEXT NOT NULL,
        precautions_ta_json TEXT NOT NULL,
        references_json TEXT NOT NULL,
        keywords_en TEXT NOT NULL,
        keywords_ta TEXT NOT NULL,
        featured INTEGER NOT NULL DEFAULT 0 CHECK (featured IN (0, 1))
      )
    ''');
    await db.execute('''
      CREATE TABLE ${DbConstants.tableBookmarks} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        topic_id INTEGER NOT NULL UNIQUE REFERENCES ${DbConstants.tableTopics}(id) ON DELETE CASCADE,
        created_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> close() async {
    final db = _database;
    _database = null;
    _opening = null;
    if (db != null && db.isOpen) {
      await db.close();
    }
  }
}
