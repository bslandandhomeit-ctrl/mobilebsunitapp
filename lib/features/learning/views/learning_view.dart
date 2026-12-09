import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/app_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/lesson_repository.dart';
import '../models/lesson.dart';
import 'lesson_detail_view.dart';

const lessonCategories = ['product', 'pay_option', 'project_insight', 'faq'];

String lessonCategoryLabel(AppLocalizations l, String category) {
  switch (category) {
    case 'product':
      return l.lessonCategoryProduct;
    case 'pay_option':
      return l.lessonCategoryPayOption;
    case 'project_insight':
      return l.lessonCategoryProjectInsight;
    default:
      return l.lessonCategoryFaq;
  }
}

IconData lessonCategoryIcon(String category) {
  switch (category) {
    case 'product':
      return Icons.home_work_outlined;
    case 'pay_option':
      return Icons.payments_outlined;
    case 'project_insight':
      return Icons.insights_outlined;
    default:
      return Icons.help_outline;
  }
}

/// E-Learning: four areas (Product Learning, Pay Option, Project Insight, FAQ) with search.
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
      final lessons = await _repository.getLessons(
        category: _category,
        query: _searchController.text,
      );
      if (!mounted) return;
      setState(() => _lessons = lessons);
    } catch (_) {
      if (!mounted) return;
      setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open(Lesson lesson) async {
    await Get.to(() => LessonDetailView(lesson: lesson));
    if (mounted) _load(); // refresh the "done" marks
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    return AppPage(
      appBar: AppBar(title: Text(l.eLearningTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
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
          ),
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(l.lessonCategoryAll),
                    selected: _category == null,
                    onSelected: (_) {
                      _category = null;
                      _load();
                    },
                  ),
                ),
                for (final c in lessonCategories)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      avatar: Icon(lessonCategoryIcon(c), size: 18),
                      label: Text(lessonCategoryLabel(l, c)),
                      selected: _category == c,
                      onSelected: (_) {
                        _category = c;
                        _load();
                      },
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _failed
                ? AppEmptyState(
                    message: l.lessonLoadFailed,
                    action: OutlinedButton(
                      onPressed: _load,
                      child: Text(l.retry),
                    ),
                  )
                : _lessons.isEmpty
                ? AppEmptyState(message: l.noLessons)
                : RefreshIndicator(
                    onRefresh: _load,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: _lessons.length,
                      itemBuilder: (context, i) {
                        final lesson = _lessons[i];
                        return Card(
                          child: ListTile(
                            leading: Icon(lessonCategoryIcon(lesson.category)),
                            title: Text(lesson.title(lang)),
                            subtitle: Text(
                              lessonCategoryLabel(l, lesson.category),
                            ),
                            trailing: lesson.read
                                ? const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                  )
                                : const Icon(Icons.chevron_right_rounded),
                            onTap: () => _open(lesson),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
