import 'learning_summary.dart';

class QuizQuestion {
  QuizQuestion({
    required this.id,
    this.questionKm,
    this.questionEn,
    required this.options,
    this.optionsKm = const [],
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) => QuizQuestion(
    id: json['id'] as int,
    questionKm: json['question_km'] as String?,
    questionEn: json['question_en'] as String?,
    options: ((json['options'] ?? []) as List)
        .map((e) => e.toString())
        .toList(),
  );

  final int id;
  final String? questionKm;
  final String? questionEn;
  final List<String> options;
  final List<String> optionsKm;

  String optionKm(int i) => i < optionsKm.length ? optionsKm[i].trim() : '';

  String text(String languageCode) {
    final a = languageCode == 'km' ? questionKm : questionEn;
    final b = languageCode == 'km' ? questionEn : questionKm;
    return (a != null && a.trim().isNotEmpty) ? a : (b ?? '');
  }
}

class QuizAnswerResult {
  QuizAnswerResult({
    required this.correct,
    required this.correctIndex,
    this.explanationKm,
    this.explanationEn,
  });
  final bool correct;
  final int correctIndex;
  final String? explanationKm;
  final String? explanationEn;

  String? explanation(String languageCode) {
    final a = languageCode == 'km' ? explanationKm : explanationEn;
    final b = languageCode == 'km' ? explanationEn : explanationKm;
    final t = (a != null && a.trim().isNotEmpty) ? a : b;
    return (t == null || t.trim().isEmpty) ? null : t;
  }
}

class QuizResult {
  QuizResult({
    required this.score,
    required this.total,
    required this.passed,
    required this.results,
    required this.summary,
  });

  factory QuizResult.fromJson(Map<String, dynamic> json) => QuizResult(
    score: (json['score'] as num).toInt(),
    total: (json['total'] as num).toInt(),
    passed: json['passed'] == true,
    results: ((json['results'] ?? []) as List)
        .map(
          (e) => QuizAnswerResult(
            correct: e['correct'] == true,
            correctIndex: (e['correct_index'] as num).toInt(),
            explanationKm: e['explanation_km'] as String?,
            explanationEn: e['explanation_en'] as String?,
          ),
        )
        .toList(),
    summary: LearningSummary.fromJson(json['summary'] as Map<String, dynamic>),
  );

  final int score;
  final int total;
  final bool passed;
  final List<QuizAnswerResult> results;
  final LearningSummary summary;
}
