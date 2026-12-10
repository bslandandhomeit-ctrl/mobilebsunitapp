import 'package:flutter_test/flutter_test.dart';
import 'package:bs_contract_flutter/features/learning/models/project_book.dart';

void main() {
  test('a book from the server keeps its pages', () {
    final book = ProjectBook.fromJson({
      'id': 1,
      'title_km': 'បុរី',
      'title_en': null,
      'page_count': 2,
      'can_make_sound': true,
      'cover_url': 'http://x/001.jpg',
      'pages': [
        {
          'id': 7,
          'image_url': 'http://x/001.jpg',
          'title_km': 'ចំណងជើង',
          'text_km': null,
          'audio_url': 'http://x/1.m4a',
        },
        {'image_url': 'http://x/002.jpg', 'title_km': null, 'text_km': null},
      ],
    });
    expect(book.pages, hasLength(2));
    expect(book.canMakeSound, isTrue);
    expect(book.pages.first.id, 7);
    expect(book.pages.first.spoken, 'ចំណងជើង');
    expect(book.pages.first.audioUrl, 'http://x/1.m4a');
    expect(book.pages.last.audioUrl, isEmpty);
    expect(book.pages.last.spoken, isEmpty);
  });

  test('house codes are spoken in Khmer', () {
    final spoken = spokenText('VTS VT L1');
    expect(spoken, isNot(contains(RegExp('[A-Za-z]'))));
    expect(spoken, contains('វី ធី អេស'));
  });
}
