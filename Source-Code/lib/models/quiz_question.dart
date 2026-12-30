class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.slug,
    required this.categoryId,
    required this.questionEn,
    required this.questionTa,
    required this.optionsEn,
    required this.optionsTa,
    required this.correctIndex,
    required this.explanationEn,
    required this.explanationTa,
  });

  final int id;
  final String slug;
  final int categoryId;
  final String questionEn;
  final String questionTa;
  final List<String> optionsEn;
  final List<String> optionsTa;
  final int correctIndex;
  final String explanationEn;
  final String explanationTa;

  String question(String languageCode) =>
      languageCode == 'ta' ? questionTa : questionEn;

  List<String> options(String languageCode) =>
      languageCode == 'ta' ? optionsTa : optionsEn;

  String explanation(String languageCode) =>
      languageCode == 'ta' ? explanationTa : explanationEn;

  factory QuizQuestion.fromMap(Map<String, Object?> map) {
    return QuizQuestion(
      id: map['id'] as int,
      slug: map['slug'] as String,
      categoryId: map['category_id'] as int,
      questionEn: map['question_en'] as String,
      questionTa: map['question_ta'] as String,
      optionsEn: [
        map['opt1_en'] as String,
        map['opt2_en'] as String,
        map['opt3_en'] as String,
        map['opt4_en'] as String,
      ],
      optionsTa: [
        map['opt1_ta'] as String,
        map['opt2_ta'] as String,
        map['opt3_ta'] as String,
        map['opt4_ta'] as String,
      ],
      correctIndex: map['correct_index'] as int,
      explanationEn: map['explanation_en'] as String,
      explanationTa: map['explanation_ta'] as String,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'slug': slug,
      'category_id': categoryId,
      'question_en': questionEn,
      'question_ta': questionTa,
      'opt1_en': optionsEn[0],
      'opt2_en': optionsEn[1],
      'opt3_en': optionsEn[2],
      'opt4_en': optionsEn[3],
      'opt1_ta': optionsTa[0],
      'opt2_ta': optionsTa[1],
      'opt3_ta': optionsTa[2],
      'opt4_ta': optionsTa[3],
      'correct_index': correctIndex,
      'explanation_en': explanationEn,
      'explanation_ta': explanationTa,
    };
  }
}
