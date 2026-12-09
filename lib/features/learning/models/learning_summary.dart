/// Progress, streak, points and badges of the signed-in user (`api/lessons/summary`).
class CategoryProgress {
  CategoryProgress({
    required this.category,
    required this.total,
    required this.done,
  });
  final String category;
  final int total;
  final int done;
}

class LearningBadge {
  LearningBadge({required this.key, required this.earned});
  final String key;
  final bool earned;
}

class LearningSummary {
  LearningSummary({
    required this.total,
    required this.done,
    required this.streak,
    required this.points,
    required this.categories,
    required this.badges,
  });

  factory LearningSummary.fromJson(Map<String, dynamic> json) =>
      LearningSummary(
        total: (json['total'] as num?)?.toInt() ?? 0,
        done: (json['done'] as num?)?.toInt() ?? 0,
        streak: (json['streak'] as num?)?.toInt() ?? 0,
        points: (json['points'] as num?)?.toInt() ?? 0,
        categories: ((json['categories'] ?? []) as List)
            .map(
              (e) => CategoryProgress(
                category: (e['category'] ?? '').toString(),
                total: (e['total'] as num?)?.toInt() ?? 0,
                done: (e['done'] as num?)?.toInt() ?? 0,
              ),
            )
            .toList(),
        badges: ((json['badges'] ?? []) as List)
            .map(
              (e) => LearningBadge(
                key: (e['key'] ?? '').toString(),
                earned: e['earned'] == true,
              ),
            )
            .toList(),
      );

  final int total;
  final int done;
  final int streak;
  final int points;
  final List<CategoryProgress> categories;
  final List<LearningBadge> badges;

  CategoryProgress? of(String category) {
    for (final c in categories) {
      if (c.category == category) return c;
    }
    return null;
  }

  Set<String> get earnedKeys =>
      badges.where((b) => b.earned).map((b) => b.key).toSet();
}
