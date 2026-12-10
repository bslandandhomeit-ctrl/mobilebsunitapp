import 'package:flutter_test/flutter_test.dart';
import 'package:bs_contract_flutter/features/learning/models/project_book.dart';

void main() {
  test('a book from the server keeps its pages', () {
    final book = ProjectBook.fromJson({
      'id': 1,
      'title_km': 'បុរី',
      'title_en': null,
      'page_count': 2,
      'cover_url': 'http://x/001.jpg',
      'pages': [
        {
          'image_url': 'http://x/001.jpg',
          'title_km': 'ចំណងជើង',
          'text_km': null,
        },
        {'image_url': 'http://x/002.jpg', 'title_km': null, 'text_km': null},
      ],
    });
    expect(book.pages, hasLength(2));
    expect(book.pages.first.spoken, 'ចំណងជើង');
    expect(book.pages.last.spoken, isEmpty);
  });

  test('house codes are spoken in Khmer', () {
    final spoken = spokenText('VTS VT L1');
    expect(spoken, isNot(contains(RegExp('[A-Za-z]'))));
    expect(spoken, contains('វី ធី អេស'));
  });
}
