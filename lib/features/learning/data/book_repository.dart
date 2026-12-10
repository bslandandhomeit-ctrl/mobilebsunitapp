import 'package:dio/dio.dart';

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

  /// Sends the sound of one page and returns its address.
  Future<String> uploadAudio({
    required int bookId,
    required BookPage page,
    required String path,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      'api/books/$bookId/pages/${page.id}/audio',
      data: FormData.fromMap({
        'words': page.words,
        'audio': await MultipartFile.fromFile(path, filename: '${page.id}.wav'),
      }),
    );
    return '${(response.data!['data'] as Map)['audio_url']}';
  }
}
