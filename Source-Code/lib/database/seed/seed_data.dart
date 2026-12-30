import 'package:sqflite/sqflite.dart';

import '../database_constants.dart';
import 'seed_categories.dart';
import 'seed_quiz_a.dart';
import 'seed_quiz_b.dart';
import 'seed_tips.dart';
import 'seed_topics.dart';

class SeedData {
  static const expectedCategoryCount = 10;
  static const expectedTopicCount = 40;
  static const expectedQuizCount = 50;
  static const expectedTipCount = 30;

  static Future<void> seedAll(DatabaseExecutor db) async {
    for (final category in SeedCategories.items) {
      await db.insert(
        DbConstants.tableCategories,
        category.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }

    for (final row in SeedTopics.all) {
      await db.insert(
        DbConstants.tableTopics,
        row,
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }

    for (final row in SeedQuizA.items) {
      await db.insert(
        DbConstants.tableQuizQuestions,
        row,
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    for (final row in SeedQuizB.items) {
      await db.insert(
        DbConstants.tableQuizQuestions,
        row,
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }

    for (final tip in SeedTips.items) {
      await db.insert(
        DbConstants.tableSafetyTips,
        tip.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
  }

  static Future<void> ensureSeeded(Database db) async {
    final counts = await Future.wait<int>([
      _count(db, DbConstants.tableCategories),
      _count(db, DbConstants.tableTopics),
      _count(db, DbConstants.tableQuizQuestions),
      _count(db, DbConstants.tableSafetyTips),
    ]);

    final needsSeed = counts[0] < expectedCategoryCount ||
        counts[1] < expectedTopicCount ||
        counts[2] < expectedQuizCount ||
        counts[3] < expectedTipCount;

    if (needsSeed) {
      await db.transaction((txn) async {
        await seedAll(txn);
      });
    }
  }

  static Future<int> _count(DatabaseExecutor db, String table) async {
    final result = await db.rawQuery('SELECT COUNT(*) AS c FROM $table');
    final value = result.first['c'];
    if (value is int) return value;
    if (value is num) return value.toInt();
    return 0;
  }
}
