class ProgressSummary {
  const ProgressSummary({
    required this.topicsCompleted,
    required this.totalTopics,
    required this.quizzesAttempted,
    required this.bestPercentage,
    required this.averagePercentage,
    required this.completedTopicIds,
    required this.categoryCompleted,
    required this.categoryTotals,
  });

  const ProgressSummary.empty()
      : topicsCompleted = 0,
        totalTopics = 0,
        quizzesAttempted = 0,
        bestPercentage = 0,
        averagePercentage = 0,
        completedTopicIds = const <int>{},
        categoryCompleted = const <int, int>{},
        categoryTotals = const <int, int>{};

  final int topicsCompleted;
  final int totalTopics;
  final int quizzesAttempted;
  final double bestPercentage;
  final double averagePercentage;
  final Set<int> completedTopicIds;
  final Map<int, int> categoryCompleted;
  final Map<int, int> categoryTotals;

  double get overallFraction =>
      totalTopics == 0 ? 0 : (topicsCompleted / totalTopics).clamp(0, 1);

  double get overallPercentage => overallFraction * 100;

  double categoryFraction(int categoryId) {
    final total = categoryTotals[categoryId] ?? 0;
    if (total == 0) return 0;
    return ((categoryCompleted[categoryId] ?? 0) / total).clamp(0, 1);
  }

  bool isTopicCompleted(int topicId) => completedTopicIds.contains(topicId);
}
