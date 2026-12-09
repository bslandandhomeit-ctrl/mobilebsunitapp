import '../../../core/network/api_client.dart';
import '../models/learning_summary.dart';
import '../models/lesson.dart';
import '../models/quiz.dart';

class LessonRepository {
  final ApiClient _client = ApiClient.instance;

  Future<List<Lesson>> getLessons({String? category, String? query}) async {
    final response = await _client.get<Map<String, dynamic>>(
      'api/lessons',
      queryParameters: {
        'category': ?category,
        if (query?.trim().isNotEmpty ?? false) 'q': query!.trim(),
      },
    );
    return ((response.data!['data'] ?? []) as List)
        .map((e) => Lesson.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<Lesson> getLesson(int id) async {
    final response = await _client.get<Map<String, dynamic>>('api/lessons/$id');
    return Lesson.fromJson(response.data!['data'] as Map<String, dynamic>);
  }

  Future<void> markRead(int id) async {
    await _client.post('api/lessons/$id/read');
  }

  Future<LearningSummary> getSummary() async {
    final response = await _client.get<Map<String, dynamic>>(
      'api/lessons/summary',
    );
    return LearningSummary.fromJson(
      response.data!['data'] as Map<String, dynamic>,
    );
  }

  Future<List<QuizQuestion>> getQuiz(int id) async {
    final response = await _client.get<Map<String, dynamic>>(
      'api/lessons/$id/quiz',
    );
    return ((response.data!['data'] ?? []) as List)
        .map((e) => QuizQuestion.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<QuizResult> submitQuiz(int id, List<int> answers) async {
    final response = await _client.post<Map<String, dynamic>>(
      'api/lessons/$id/quiz',
      data: {'answers': answers},
    );
    return QuizResult.fromJson(response.data!['data'] as Map<String, dynamic>);
  }
}
