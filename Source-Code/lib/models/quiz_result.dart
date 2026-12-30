class QuizResult {
  const QuizResult({
    this.id,
    required this.categorySlug,
    required this.score,
    required this.totalQuestions,
    required this.percentage,
    required this.completedAt,
  });

  final int? id;
  final String categorySlug;
  final int score;
  final int totalQuestions;
  final double percentage;
  final DateTime completedAt;

  factory QuizResult.fromMap(Map<String, Object?> map) {
    return QuizResult(
      id: map['id'] as int?,
      categorySlug: map['category_slug'] as String,
      score: map['score'] as int,
      totalQuestions: map['total_questions'] as int,
      percentage: (map['percentage'] as num).toDouble(),
      completedAt: DateTime.parse(map['completed_at'] as String),
    );
  }

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'category_slug': categorySlug,
        'score': score,
        'total_questions': totalQuestions,
        'percentage': percentage,
        'completed_at': completedAt.toIso8601String(),
      };
}
