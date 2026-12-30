import 'package:flutter/foundation.dart';

import '../database/safety_repository.dart';
import '../models/progress_summary.dart';
import '../models/quiz_question.dart';
import '../models/quiz_result.dart';
import '../models/safety_category.dart';
import '../models/safety_tip.dart';
import '../models/safety_topic.dart';

class ContentProvider extends ChangeNotifier {
  ContentProvider(this._repository);

  final SafetyRepository _repository;

  bool _loading = false;
  String? _error;
  List<SafetyCategory> _categories = const [];
  SafetyTopic? _featuredTopic;
  SafetyTip? _dailyTip;
  ProgressSummary? _progress;

  bool get loading => _loading;
  String? get error => _error;
  List<SafetyCategory> get categories => _categories;
  SafetyTopic? get featuredTopic => _featuredTopic;
  SafetyTip? get dailyTip => _dailyTip;
  ProgressSummary? get progress => _progress;

  Future<void> loadHome() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _categories = await _repository.getCategories();
      _featuredTopic = await _repository.getFeaturedTopic();
      _dailyTip = await _repository.getDailyTip();
      _progress = await _repository.getProgressSummary();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<List<SafetyTopic>> getTopics({int? categoryId, String? query}) {
    return _repository.getTopics(categoryId: categoryId, query: query);
  }

  Future<SafetyTopic?> getTopic(int id) => _repository.getTopicById(id);

  Future<List<SafetyTopic>> search(String query) => _repository.searchTopics(query);

  Future<List<QuizQuestion>> getCategoryQuiz(int categoryId, {int limit = 5}) =>
      _repository.getQuizQuestionsForCategory(categoryId, limit: limit);

  Future<List<QuizQuestion>> getMixedQuiz({int limit = 10}) =>
      _repository.getMixedQuiz(limit: limit);

  Future<void> saveQuizResult(QuizResult result) async {
    await _repository.saveQuizResult(result);
    _progress = await _repository.getProgressSummary();
    notifyListeners();
  }

  Future<List<QuizResult>> recentResults() => _repository.getRecentQuizResults();

  Future<ProgressSummary> refreshProgress() async {
    _progress = await _repository.getProgressSummary();
    notifyListeners();
    return _progress!;
  }

  Future<void> markCompleted(int topicId, bool completed) async {
    await _repository.markTopicCompleted(topicId, completed: completed);
    await refreshProgress();
  }

  Future<bool> isCompleted(int topicId) => _repository.isTopicCompleted(topicId);
  Future<Set<int>> completedIds() => _repository.getCompletedTopicIds();
  Future<Set<int>> bookmarkedIds() => _repository.getBookmarkedTopicIds();
  Future<bool> toggleBookmark(int topicId) async {
    final result = await _repository.toggleBookmark(topicId);
    notifyListeners();
    return result;
  }
  Future<bool> isBookmarked(int topicId) => _repository.isBookmarked(topicId);
  Future<List<SafetyTopic>> bookmarks() => _repository.getBookmarkedTopics();
  Future<void> removeBookmark(int topicId) async {
    await _repository.removeBookmark(topicId);
    notifyListeners();
  }
  Future<void> addBookmark(int topicId) async {
    await _repository.addBookmark(topicId);
    notifyListeners();
  }
}
