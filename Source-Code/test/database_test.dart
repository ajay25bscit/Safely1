
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:safely/database/app_database.dart';
import 'package:safely/database/database_constants.dart';
import 'package:safely/database/safety_repository.dart';
import 'package:safely/models/quiz_result.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite/sqflite.dart';

void main() {
  sqfliteFfiInit();
  final factory = databaseFactoryFfi;

  group('AppDatabase', () {
    late Directory dir;
    late AppDatabase db;
    late SafetyRepository repo;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('safely_db_test_');
      final path = '${dir.path}/test.db';
      db = AppDatabase(databaseFactoryOverride: factory, databasePathOverride: path);
      repo = SafetyRepository(database: db);
      await db.database; // open + seed
    });

    tearDown(() async {
      await db.close();
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    });

    test('seeds required content counts', () async {
      final database = await db.database;
      final cats = Sqflite.firstIntValue(await database.rawQuery('SELECT COUNT(*) FROM ${DbConstants.tableCategories}'));
      final topics = Sqflite.firstIntValue(await database.rawQuery('SELECT COUNT(*) FROM ${DbConstants.tableTopics}'));
      final questions = Sqflite.firstIntValue(await database.rawQuery('SELECT COUNT(*) FROM ${DbConstants.tableQuizQuestions}'));
      final tips = Sqflite.firstIntValue(await database.rawQuery('SELECT COUNT(*) FROM ${DbConstants.tableSafetyTips}'));
      expect(cats, 10);
      expect(topics, greaterThanOrEqualTo(30));
      expect(questions, greaterThanOrEqualTo(50));
      expect(tips, greaterThanOrEqualTo(30));
    });

    test('seed is idempotent', () async {
      final database = await db.database;
      await db.close();
      final reopened = AppDatabase(databaseFactoryOverride: factory, databasePathOverride: '${dir.path}/test.db');
      await reopened.database;
      final database2 = await reopened.database;
      final topics = Sqflite.firstIntValue(await database2.rawQuery('SELECT COUNT(*) FROM ${DbConstants.tableTopics}'));
      expect(topics, greaterThanOrEqualTo(30));
      await reopened.close();
    });

    test('search finds English and Tamil content', () async {
      final en = await repo.searchTopics('helmet');
      expect(en.any((t) => t.titleEn.toLowerCase().contains('helmet')), isTrue);
      final ta = await repo.searchTopics('????????');
      expect(ta.isNotEmpty, isTrue);
    });

    test('bookmark toggle has no duplicates', () async {
      final topics = await repo.getTopics();
      final id = topics.first.id;
      await repo.addBookmark(id);
      await repo.addBookmark(id);
      final database = await db.database;
      final count = Sqflite.firstIntValue(await database.rawQuery('SELECT COUNT(*) FROM ${DbConstants.tableBookmarks} WHERE topic_id = ?', [id]));
      expect(count, 1);
      final removed = await repo.toggleBookmark(id);
      expect(removed, isFalse);
    });

    test('quiz result and progress summary work', () async {
      final categories = await repo.getCategories();
      final first = categories.first;
      await repo.saveQuizResult(QuizResult(categorySlug: first.slug, score: 4, totalQuestions: 5, percentage: 80, completedAt: DateTime.now()));
      final results = await repo.getRecentQuizResults();
      expect(results, isNotEmpty);
      expect(results.first.percentage, 80);

      final topics = await repo.getTopics(categoryId: first.id);
      await repo.markTopicCompleted(topics.first.id, completed: true);
      final summary = await repo.getProgressSummary();
      expect(summary.topicsCompleted, 1);
      expect(summary.bestPercentage, 80);
    });

    test('migration v1 to v2 preserves data', () async {
      final migDir = await Directory.systemTemp.createTemp('safely_mig_');
      final path = '${migDir.path}/mig.db';
      final oldDb = await factory.openDatabase(path, options: OpenDatabaseOptions(version: 1, onConfigure: (d) async => d.execute('PRAGMA foreign_keys = ON'), onCreate: (d, v) async {
        await AppDatabase.createSchemaV1ForTesting(d);
        await d.execute('''CREATE TABLE ${DbConstants.tableQuizQuestions} (id INTEGER PRIMARY KEY AUTOINCREMENT, category_id INTEGER NOT NULL, slug TEXT NOT NULL UNIQUE, question_en TEXT NOT NULL, question_ta TEXT NOT NULL, opt1_en TEXT NOT NULL,opt2_en TEXT NOT NULL,opt3_en TEXT NOT NULL,opt4_en TEXT NOT NULL,opt1_ta TEXT NOT NULL,opt2_ta TEXT NOT NULL,opt3_ta TEXT NOT NULL,opt4_ta TEXT NOT NULL,correct_index INTEGER NOT NULL, explanation_en TEXT NOT NULL, explanation_ta TEXT NOT NULL)''');
        await d.execute('''CREATE TABLE ${DbConstants.tableQuizResults} (id INTEGER PRIMARY KEY AUTOINCREMENT, category_id INTEGER, score INTEGER NOT NULL, total_questions INTEGER NOT NULL, created_at TEXT NOT NULL)''');
        await d.execute('''CREATE TABLE ${DbConstants.tableLearningProgress} (topic_id INTEGER PRIMARY KEY, is_completed INTEGER NOT NULL DEFAULT 1, completed_at TEXT NOT NULL)''');
        await d.execute('''CREATE TABLE ${DbConstants.tableSafetyTips} (id INTEGER PRIMARY KEY AUTOINCREMENT, category_id INTEGER NOT NULL, slug TEXT NOT NULL UNIQUE, tip_en TEXT NOT NULL, tip_ta TEXT NOT NULL)''');
        await d.insert(DbConstants.tableCategories, {
          'id': 1,'slug':'personal','name_en':'Personal Safety','name_ta':'??????? ??????????','tagline_en':'t','tagline_ta':'t','icon_key':'personal','color_hex':'#0B5CAD','sort_order':1
        });
        await d.insert(DbConstants.tableTopics, {
          'category_id':1,'slug':'t1','title_en':'T1','title_ta':'?1','summary_en':'s','summary_ta':'?','rights_en_json':'[]','rights_ta_json':'[]','example_en':'e','example_ta':'?','actions_en_json':'[]','actions_ta_json':'[]','precautions_en_json':'[]','precautions_ta_json':'[]','references_json':'[]','keywords_en':'k','keywords_ta':'?','featured':0
        });
        await d.insert(DbConstants.tableLearningProgress, {'topic_id':1,'is_completed':1,'completed_at':DateTime.now().toIso8601String()});
        await d.insert(DbConstants.tableQuizResults, {'category_id':1,'score':3,'total_questions':5,'created_at':DateTime.now().toIso8601String()});
      }));
      await oldDb.close();

      final upgraded = AppDatabase(databaseFactoryOverride: factory, databasePathOverride: path, version: 2);
      final database = await upgraded.database;
      final cols = await database.rawQuery('PRAGMA table_info(${DbConstants.tableTopics})');
      expect(cols.any((r) => r['name'] == 'last_reviewed'), isTrue);
      final progressCols = await database.rawQuery('PRAGMA table_info(${DbConstants.tableLearningProgress})');
      expect(progressCols.any((r) => r['name'] == 'completed'), isTrue);
      final resultCols = await database.rawQuery('PRAGMA table_info(${DbConstants.tableQuizResults})');
      expect(resultCols.any((r) => r['name'] == 'completed_at'), isTrue);
      expect(resultCols.any((r) => r['name'] == 'category_slug'), isTrue);
      final migratedResult = (await database.query(DbConstants.tableQuizResults)).first;
      expect(migratedResult['category_slug'], 'personal');
      expect(migratedResult['percentage'], 60.0);
      final topicCount = Sqflite.firstIntValue(await database.rawQuery('SELECT COUNT(*) FROM ${DbConstants.tableTopics}'));
      expect(topicCount, greaterThanOrEqualTo(1));
      await upgraded.close();
      await migDir.delete(recursive: true);
    });
  });
}
