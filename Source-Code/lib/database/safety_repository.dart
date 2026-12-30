import 'dart:math';

import 'package:sqflite/sqflite.dart';

import '../models/progress_summary.dart';
import '../models/quiz_question.dart';
import '../models/quiz_result.dart';
import '../models/safety_category.dart';
import '../models/safety_tip.dart';
import '../models/safety_topic.dart';
import 'app_database.dart';
import 'database_constants.dart';

class SafetyRepository {
  SafetyRepository({AppDatabase? database, this.debugForceError = false})
      : _database = database ?? AppDatabase.instance;

  final AppDatabase _database;
  bool debugForceError; // ignore: prefer_initializing_formals

  // For UI/tests to simulate error state.
  void setDebugForceError(bool value) {
    debugForceError = value;
  }

  void _maybeThrow() {
    if (debugForceError) {
      throw StateError('Simulated repository error');
    }
  }

  Future<Database> get _db async => _database.database;

  Future<List<SafetyCategory>> getCategories() async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.query(
      DbConstants.tableCategories,
      orderBy: 'sort_order ASC, id ASC',
    );
    return rows.map(SafetyCategory.fromMap).toList();
  }

  Future<SafetyCategory?> getCategoryById(int id) async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.query(
      DbConstants.tableCategories,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return SafetyCategory.fromMap(rows.first);
  }

  Future<SafetyCategory?> getCategoryBySlug(String slug) async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.query(
      DbConstants.tableCategories,
      where: 'slug = ?',
      whereArgs: [slug],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return SafetyCategory.fromMap(rows.first);
  }

  Future<List<SafetyTopic>> getTopics({int? categoryId, String? query}) async {
    _maybeThrow();
    final db = await _db;
    final where = <String>[];
    final args = <Object?>[];
    if (categoryId != null) {
      where.add('t.category_id = ?');
      args.add(categoryId);
    }
    final q = query?.trim();
    if (q != null && q.isNotEmpty) {
      final like = '%${_escapeLike(q.toLowerCase())}%';
      where.add('('
          'LOWER(t.title_en) LIKE ? ESCAPE \'\\\' OR '
          'LOWER(t.title_ta) LIKE ? ESCAPE \'\\\' OR '
          'LOWER(t.summary_en) LIKE ? ESCAPE \'\\\' OR '
          'LOWER(t.summary_ta) LIKE ? ESCAPE \'\\\' OR '
          'LOWER(t.keywords_en) LIKE ? ESCAPE \'\\\' OR '
          'LOWER(t.keywords_ta) LIKE ? ESCAPE \'\\\' OR '
          'LOWER(c.name_en) LIKE ? ESCAPE \'\\\' OR '
          'LOWER(c.name_ta) LIKE ? ESCAPE \'\\\''
          ')');
      args.addAll([like, like, like, like, like, like, like, like]);
    }
    final rows = await db.rawQuery('''
      SELECT t.*, c.slug AS category_slug, c.name_en AS category_name_en, c.name_ta AS category_name_ta
      FROM ${DbConstants.tableTopics} t
      JOIN ${DbConstants.tableCategories} c ON c.id = t.category_id
      ${where.isEmpty ? '' : 'WHERE ${where.join(' AND ')}'}
      ORDER BY c.sort_order ASC, t.id ASC
    ''', args);
    return rows.map(SafetyTopic.fromMap).toList();
  }

  Future<SafetyTopic?> getTopicById(int id) async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.rawQuery('''
      SELECT t.*, c.slug AS category_slug, c.name_en AS category_name_en, c.name_ta AS category_name_ta
      FROM ${DbConstants.tableTopics} t
      JOIN ${DbConstants.tableCategories} c ON c.id = t.category_id
      WHERE t.id = ?
      LIMIT 1
    ''', [id]);
    if (rows.isEmpty) return null;
    return SafetyTopic.fromMap(rows.first);
  }

  Future<SafetyTopic?> getFeaturedTopic() async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.rawQuery('''
      SELECT t.*, c.slug AS category_slug, c.name_en AS category_name_en, c.name_ta AS category_name_ta
      FROM ${DbConstants.tableTopics} t
      JOIN ${DbConstants.tableCategories} c ON c.id = t.category_id
      WHERE t.featured = 1
      ORDER BY t.id ASC
      LIMIT 1
    ''');
    if (rows.isNotEmpty) return SafetyTopic.fromMap(rows.first);
    final all = await db.rawQuery('''
      SELECT t.*, c.slug AS category_slug, c.name_en AS category_name_en, c.name_ta AS category_name_ta
      FROM ${DbConstants.tableTopics} t
      JOIN ${DbConstants.tableCategories} c ON c.id = t.category_id
      ORDER BY t.id ASC LIMIT 1
    ''');
    return all.isEmpty ? null : SafetyTopic.fromMap(all.first);
  }

  Future<SafetyTip> getDailyTip({DateTime? date}) async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.rawQuery('''
      SELECT tip.*, c.slug AS category_slug
      FROM ${DbConstants.tableSafetyTips} tip
      JOIN ${DbConstants.tableCategories} c ON c.id = tip.category_id
      ORDER BY tip.id ASC
    ''');
    if (rows.isEmpty) {
      throw StateError('No safety tips found');
    }
    final d = date ?? DateTime.now();
    final dayOfYear = int.parse('${d.year}${d.month.toString().padLeft(2, '0')}${d.day.toString().padLeft(2, '0')}');
    final index = dayOfYear % rows.length;
    return SafetyTip.fromMap(rows[index]);
  }

  Future<List<SafetyTopic>> searchTopics(String query) async {
    final q = query.trim();
    if (q.isEmpty) return [];
    return getTopics(query: q);
  }

  // Bookmarks
  Future<List<SafetyTopic>> getBookmarkedTopics() async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.rawQuery('''
      SELECT t.*, c.slug AS category_slug, c.name_en AS category_name_en, c.name_ta AS category_name_ta,
             b.created_at AS bookmarked_at
      FROM ${DbConstants.tableBookmarks} b
      JOIN ${DbConstants.tableTopics} t ON t.id = b.topic_id
      JOIN ${DbConstants.tableCategories} c ON c.id = t.category_id
      ORDER BY b.created_at DESC, b.id DESC
    ''');
    return rows.map(SafetyTopic.fromMap).toList();
  }

  Future<Set<int>> getBookmarkedTopicIds() async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.query(DbConstants.tableBookmarks, columns: ['topic_id']);
    return rows.map((r) => r['topic_id'] as int).toSet();
  }

  Future<bool> isBookmarked(int topicId) async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.query(
      DbConstants.tableBookmarks,
      columns: ['id'],
      where: 'topic_id = ?',
      whereArgs: [topicId],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  Future<void> addBookmark(int topicId) async {
    _maybeThrow();
    final db = await _db;
    await db.insert(
      DbConstants.tableBookmarks,
      {
        'topic_id': topicId,
        'created_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> removeBookmark(int topicId) async {
    _maybeThrow();
    final db = await _db;
    await db.delete(
      DbConstants.tableBookmarks,
      where: 'topic_id = ?',
      whereArgs: [topicId],
    );
  }

  Future<bool> toggleBookmark(int topicId) async {
    final exists = await isBookmarked(topicId);
    if (exists) {
      await removeBookmark(topicId);
      return false;
    }
    await addBookmark(topicId);
    return true;
  }

  // Quiz
  Future<List<QuizQuestion>> getQuizQuestions({int? categoryId, int? limit}) async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.query(
      DbConstants.tableQuizQuestions,
      where: categoryId == null ? null : 'category_id = ?',
      whereArgs: categoryId == null ? null : [categoryId],
      orderBy: categoryId == null ? 'id ASC' : 'id ASC',
    );
    final list = rows.map(QuizQuestion.fromMap).toList();
    if (limit != null && list.length > limit) {
      // deterministic but mixed by day for "mixed" mode when categoryId null
      if (categoryId == null) {
        final seed = DateTime.now().year * 1000 + int.parse('${DateTime.now().month}${DateTime.now().day}');
        list.shuffle(Random(seed));
      }
      return list.take(limit).toList();
    }
    return list;
  }

  Future<List<QuizQuestion>> getQuizQuestionsForCategory(int categoryId, {int limit = 5}) async {
    final questions = await getQuizQuestions(categoryId: categoryId);
    if (questions.length <= limit) return questions;
    return questions.take(limit).toList();
  }

  Future<List<QuizQuestion>> getMixedQuiz({int limit = 10}) async {
    final questions = await getQuizQuestions();
    questions.shuffle(Random(DateTime.now().millisecondsSinceEpoch ~/ 60000));
    return questions.take(min(limit, questions.length)).toList();
  }

  Future<int> saveQuizResult(QuizResult result) async {
    _maybeThrow();
    final db = await _db;
    return db.insert(DbConstants.tableQuizResults, result.toMap());
  }

  Future<List<QuizResult>> getRecentQuizResults({int limit = 10}) async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.rawQuery('''
      SELECT r.*
      FROM ${DbConstants.tableQuizResults} r
      ORDER BY datetime(r.completed_at) DESC, r.id DESC
      LIMIT ?
    ''', [limit]);
    return rows.map((row) => QuizResult.fromMap(Map<String, Object?>.from(row))).toList();
  }

  // Progress
  Future<void> markTopicCompleted(int topicId, {bool completed = true}) async {
    _maybeThrow();
    final db = await _db;
    if (completed) {
      await db.insert(
        DbConstants.tableLearningProgress,
        {
          'topic_id': topicId,
          'completed': 1,
          'completed_at': DateTime.now().toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } else {
      await db.delete(
        DbConstants.tableLearningProgress,
        where: 'topic_id = ?',
        whereArgs: [topicId],
      );
    }
  }

  Future<bool> isTopicCompleted(int topicId) async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.query(
      DbConstants.tableLearningProgress,
      columns: ['id'],
      where: 'topic_id = ? AND completed = 1',
      whereArgs: [topicId],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  Future<Set<int>> getCompletedTopicIds() async {
    _maybeThrow();
    final db = await _db;
    final rows = await db.query(
      DbConstants.tableLearningProgress,
      columns: ['topic_id'],
      where: 'completed = 1',
    );
    return rows.map((r) => r['topic_id'] as int).toSet();
  }

  Future<ProgressSummary> getProgressSummary() async {
    _maybeThrow();
    final db = await _db;

    final totalTopics = Sqflite.firstIntValue(await db.rawQuery(
      'SELECT COUNT(*) FROM ${DbConstants.tableTopics}',
    )) ?? 0;
    final completedTopics = Sqflite.firstIntValue(await db.rawQuery(
      'SELECT COUNT(*) FROM ${DbConstants.tableLearningProgress} WHERE completed = 1',
    )) ?? 0;

    final quizAgg = (await db.rawQuery('''
      SELECT COUNT(*) AS attempts,
             MAX(score * 100.0 / total_questions) AS best_pct,
             AVG(score * 100.0 / total_questions) AS avg_pct
      FROM ${DbConstants.tableQuizResults}
    ''')).first;
    final attempts = (quizAgg['attempts'] as int?) ?? (quizAgg['attempts'] as num?)?.toInt() ?? 0;
    final bestPct = (quizAgg['best_pct'] as num?)?.toDouble() ?? 0.0;
    final avgPct = (quizAgg['avg_pct'] as num?)?.toDouble() ?? 0.0;

    final byCatRows = await db.rawQuery('''
      SELECT c.id, c.slug, c.name_en, c.name_ta,
             COUNT(t.id) AS total_topics,
             SUM(CASE WHEN lp.completed = 1 THEN 1 ELSE 0 END) AS completed_topics
      FROM ${DbConstants.tableCategories} c
      LEFT JOIN ${DbConstants.tableTopics} t ON t.category_id = c.id
      LEFT JOIN ${DbConstants.tableLearningProgress} lp ON lp.topic_id = t.id AND lp.completed = 1
      GROUP BY c.id, c.slug, c.name_en, c.name_ta
      ORDER BY c.sort_order ASC
    ''');

    final completedIds = await getCompletedTopicIds();

    final categoryCompleted = <int, int>{};
    final categoryTotals = <int, int>{};
    for (final row in byCatRows) {
      final id = (row['id'] as num).toInt();
      categoryTotals[id] = (row['total_topics'] as num?)?.toInt() ?? 0;
      categoryCompleted[id] = (row['completed_topics'] as num?)?.toInt() ?? 0;
    }

    return ProgressSummary(
      topicsCompleted: completedTopics,
      totalTopics: totalTopics,
      quizzesAttempted: attempts,
      bestPercentage: bestPct,
      averagePercentage: avgPct,
      completedTopicIds: completedIds,
      categoryCompleted: categoryCompleted,
      categoryTotals: categoryTotals,
    );
  }

  String _escapeLike(String input) {
    return input.replaceAll('\\', '\\\\').replaceAll('%', '\\%').replaceAll('_', '\\_');
  }
}
