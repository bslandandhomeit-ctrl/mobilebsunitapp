import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/widgets/app_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/lesson_repository.dart';
import '../models/learning_summary.dart';
import '../models/lesson.dart';
import 'book_views.dart';
import 'learning_widgets.dart';
import 'lesson_detail_view.dart';

/// E-Learning home: your progress, streak and badges, four areas, and the lesson list.
class LearningView extends StatefulWidget {
  const LearningView({super.key});

  @override
  State<LearningView> createState() => _LearningViewState();
}

class _LearningViewState extends State<LearningView> {
  final _repository = LessonRepository();
  final _searchController = TextEditingController();
  String? _category; // null = all areas
  List<Lesson> _lessons = [];
  LearningSummary? _summary;
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final results = await Future.wait([
        _repository.getLessons(
          category: _category,
          query: _searchController.text,
        ),
        _repository.getSummary(),
      ]);
      if (!mounted) return;
      setState(() {
        _lessons = results[0] as List<Lesson>;
        _summary = results[1] as LearningSummary;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open(Lesson lesson) async {
    await Get.to(() => LessonDetailView(lesson: lesson));
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return AppPage(
      appBar: AppBar(title: Text(l.eLearningTitle)),
      body: _loading && _summary == null
          ? const Center(child: CircularProgressIndicator())
          : _failed && _summary == null
          ? AppEmptyState(
              message: l.lessonLoadFailed,
              action: OutlinedButton(onPressed: _load, child: Text(l.retry)),
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                children: [
                  if (_summary != null) _SummaryCard(summary: _summary!),
                  const SizedBox(height: 12),
                  Card(
                    margin: EdgeInsets.zero,
                    child: ListTile(
                      leading: const Icon(Icons.menu_book_rounded, size: 34),
                      title: const Text('សៀវភៅគម្រោង'),
                      subtitle: const Text('Project Books · អាន និងស្តាប់'),
                      trailing: const Icon(Icons.headphones_rounded),
                      onTap: () => Get.to(() => const ProjectBooksView()),
                    ),
                  ),
                  if (_summary != null) ...[
                    const SizedBox(height: 18),
                    Text(
                      l.learnBadgesTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 96,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _summary!.badges.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (_, i) => BadgeChip(
                          badgeKey: _summary!.badges[i].key,
                          earned: _summary!.badges[i].earned,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Text(
                    l.learnAreasTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.35,
                    children: [
                      for (final c in LessonStyle.categories)
                        _AreaCard(
                          category: c,
                          progress: _summary?.of(c),
                          selected: _category == c,
                          onTap: () {
                            _category = _category == c ? null : c;
                            _load();
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _load(),
                    decoration: InputDecoration(
                      hintText: l.lessonSearchHint,
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                _load();
                              },
                            ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _category == null
                        ? l.learnAllLessons
                        : LessonStyle.label(l, _category!),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (_lessons.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(child: Text(l.noLessons)),
                    )
                  else
                    for (final lesson in _lessons)
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 2,
                          ),
                          leading: _LessonThumb(lesson: lesson),
                          title: BiText(
                            lesson.titleKm ?? '',
                            lesson.titleEn ?? '',
                            kmSize: 15,
                            enSize: 12,
                            maxLines: 1,
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Text(
                              LessonStyle.label(l, lesson.category),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: LessonStyle.color(lesson.category),
                              ),
                            ),
                          ),
                          trailing: lesson.read
                              ? const Icon(
                                  Icons.check_circle,
                                  color: Color(0xFF1F9D6B),
                                )
                              : const Icon(Icons.chevron_right_rounded),
                          onTap: () => _open(lesson),
                        ),
                      ),
                ],
              ),
            ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.summary});
  final LearningSummary summary;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final ratio = summary.total == 0 ? 0.0 : summary.done / summary.total;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.brand, Color(0xFF0E4F7C)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.learnYourLearning,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${summary.done}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 5, left: 6),
                child: Text(
                  '/ ${summary.total} ${l.learnLessonsDone}',
                  style: const TextStyle(color: Colors.white, fontSize: 15),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 10,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation(Color(0xFF7BE0B0)),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _Pill(
                icon: Icons.local_fire_department_rounded,
                color: const Color(0xFFFFB35C),
                text: '${summary.streak} ${l.learnStreakDays}',
              ),
              const SizedBox(width: 10),
              _Pill(
                icon: Icons.star_rounded,
                color: const Color(0xFFFFE066),
                text: '${summary.points} ${l.learnPoints}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.color, required this.text});
  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.16),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class _AreaCard extends StatelessWidget {
  const _AreaCard({
    required this.category,
    required this.progress,
    required this.selected,
    required this.onTap,
  });
  final String category;
  final CategoryProgress? progress;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final color = LessonStyle.color(category);
    final total = progress?.total ?? 0;
    final done = progress?.done ?? 0;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: selected ? 0.20 : 0.11),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? color : color.withValues(alpha: 0.25),
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    LessonStyle.icon(category),
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const Spacer(),
                Text(
                  '$done/$total',
                  style: TextStyle(color: color, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            Text(
              LessonStyle.label(l, category),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: total == 0 ? 0 : done / total,
                minHeight: 6,
                backgroundColor: color.withValues(alpha: 0.18),
                valueColor: AlwaysStoppedAnimation(color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small picture of the lesson (its cover) with the area icon on the corner; the area icon alone when there is no picture.
class _LessonThumb extends StatelessWidget {
  const _LessonThumb({required this.lesson});
  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final color = LessonStyle.color(lesson.category);
    final icon = Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(LessonStyle.icon(lesson.category), color: color, size: 26),
    );
    return SizedBox(
      width: 58,
      height: 58,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: lesson.coverUrl == null
                ? icon
                : Image.network(
                    lesson.coverUrl!,
                    width: 54,
                    height: 54,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => icon,
                  ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Icon(
                LessonStyle.icon(lesson.category),
                color: Colors.white,
                size: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
