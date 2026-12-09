import '../../../core/network/api_client.dart';
import '../models/lesson.dart';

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
}
