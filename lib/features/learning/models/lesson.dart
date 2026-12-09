/// An E-Learning lesson from `api/lessons` (published only). Khmer and English text; the screen picks by language.
class Lesson {
  Lesson({
    required this.id,
    required this.category,
    this.titleKm,
    this.titleEn,
    this.bodyKm,
    this.bodyEn,
    this.unitTypeId,
    this.videoUrl,
    this.coverUrl,
    this.read = false,
    this.cardsKm = const [],
    this.cardsEn = const [],
    this.quizCount = 0,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
    id: json['id'] as int,
    category: (json['category'] ?? '').toString(),
    titleKm: json['title_km'] as String?,
    titleEn: json['title_en'] as String?,
    bodyKm: json['body_km'] as String?,
    bodyEn: json['body_en'] as String?,
    unitTypeId: json['unit_type_id'] as int?,
    videoUrl: json['video_url'] as String?,
    coverUrl: json['cover_url'] as String?,
    read: json['read'] == true,
    cardsKm: _strings(json['cards_km']),
    cardsEn: _strings(json['cards_en']),
    quizCount: (json['quiz_count'] as num?)?.toInt() ?? 0,
  );

  static List<String> _strings(dynamic v) =>
      v is List ? v.map((e) => e.toString()).toList() : const [];

  final int id;
  final String category; // product | pay_option | project_insight | faq
  final String? titleKm;
  final String? titleEn;
  final String? bodyKm;
  final String? bodyEn;
  final int? unitTypeId;
  final String? videoUrl;
  final String? coverUrl;
  final bool read;
  final List<String> cardsKm;
  final List<String> cardsEn;
  final int quizCount;

  /// Number of swipe steps: Khmer and English cards are paired by position.
  int get stepCount =>
      cardsKm.length > cardsEn.length ? cardsKm.length : cardsEn.length;
  String stepKm(int i) => i < cardsKm.length ? cardsKm[i] : '';
  String stepEn(int i) => i < cardsEn.length ? cardsEn[i] : '';

  List<String> cards(String languageCode) {
    final preferred = languageCode == 'km' ? cardsKm : cardsEn;
    final other = languageCode == 'km' ? cardsEn : cardsKm;
    return preferred.isNotEmpty ? preferred : other;
  }

  static String _pick(String? preferred, String? other) =>
      (preferred != null && preferred.trim().isNotEmpty)
      ? preferred
      : (other ?? '');

  String title(String languageCode) =>
      languageCode == 'km' ? _pick(titleKm, titleEn) : _pick(titleEn, titleKm);

  String body(String languageCode) =>
      languageCode == 'km' ? _pick(bodyKm, bodyEn) : _pick(bodyEn, bodyKm);

  Lesson copyWith({bool? read}) => Lesson(
    id: id,
    category: category,
    titleKm: titleKm,
    titleEn: titleEn,
    bodyKm: bodyKm,
    bodyEn: bodyEn,
    unitTypeId: unitTypeId,
    videoUrl: videoUrl,
    coverUrl: coverUrl,
    read: read ?? this.read,
    cardsKm: cardsKm,
    cardsEn: cardsEn,
    quizCount: quizCount,
  );
}
