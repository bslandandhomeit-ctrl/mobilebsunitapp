/// Project books are made in the web admin from the sales brochure PDF: one
/// picture per page, with the Khmer text that the phone reads aloud.
class BookPage {
  const BookPage({required this.imageUrl, this.title = '', this.text = ''});

  final String imageUrl;
  final String title;
  final String text;

  /// What the voice reads on this page; empty for a picture-only page.
  String get spoken => spokenText(text.trim().isEmpty ? title : text).trim();

  factory BookPage.fromJson(Map<String, dynamic> json) => BookPage(
    imageUrl: '${json['image_url'] ?? ''}',
    title: '${json['title_km'] ?? ''}',
    text: '${json['text_km'] ?? ''}',
  );
}

class ProjectBook {
  const ProjectBook({
    required this.id,
    this.titleKm = '',
    this.titleEn = '',
    this.coverUrl,
    this.pageCount = 0,
    this.pages = const [],
  });

  final int id;
  final String titleKm;
  final String titleEn;
  final String? coverUrl;
  final int pageCount;

  /// Only filled when one book is loaded, not in the list.
  final List<BookPage> pages;

  factory ProjectBook.fromJson(Map<String, dynamic> json) => ProjectBook(
    id: json['id'] as int,
    titleKm: '${json['title_km'] ?? ''}',
    titleEn: '${json['title_en'] ?? ''}',
    coverUrl: json['cover_url'] as String?,
    pageCount: (json['page_count'] ?? 0) as int,
    pages: ((json['pages'] ?? []) as List)
        .map((e) => BookPage.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

/// House codes are shown as printed but spoken as Khmer letters, so the Khmer
/// voice does not stumble on English. Longer codes come first.
const _spokenCodes = {
  'VTS': 'វី ធី អេស',
  'VT': 'វី ធី',
  'VP': 'វី ភី',
  'LD': 'អិល ឌី',
  'L1': 'អិល មួយ',
  'L2': 'អិល ពីរ',
};

String spokenText(String text) {
  var spoken = text;
  _spokenCodes.forEach((code, said) {
    spoken = spoken.replaceAll(code, ' $said ');
  });
  return spoken;
}
