import '../../../core/network/api_client.dart';
import '../models/project_book.dart';

class BookRepository {
  final ApiClient _client = ApiClient.instance;

  Future<List<ProjectBook>> getBooks() async {
    final response = await _client.get<Map<String, dynamic>>('api/books');
    return ((response.data!['data'] ?? []) as List)
        .map((e) => ProjectBook.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<ProjectBook> getBook(int id) async {
    final response = await _client.get<Map<String, dynamic>>('api/books/$id');
    return ProjectBook.fromJson(response.data!['data'] as Map<String, dynamic>);
  }
}
