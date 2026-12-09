import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/app_localizations.dart';
import '../../projects/data/payment_option_repository.dart';
import '../../projects/models/payment_option.dart';
import '../data/lesson_repository.dart';
import '../models/lesson.dart';
import 'learning_widgets.dart';
import 'quiz_view.dart';

/// A lesson as swipe steps. Every step has a picture on top, then the Khmer text and, below it, the English text.
class LessonDetailView extends StatefulWidget {
  const LessonDetailView({super.key, required this.lesson});
  final Lesson lesson;

  @override
  State<LessonDetailView> createState() => _LessonDetailViewState();
}

class _LessonDetailViewState extends State<LessonDetailView> {
  final _repository = LessonRepository();
  final _pageController = PageController();
  late Lesson _lesson;
  bool _loading = true;
  bool _failed = false;
  bool _saving = false;
  int _page = 0;
  List<PaymentOption> _options = [];

  @override
  void initState() {
    super.initState();
    _lesson = widget.lesson;
    _load();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final full = await _repository.getLesson(_lesson.id);
      var options = <PaymentOption>[];
      // A Pay Option lesson also shows the LIVE payment options of its unit type.
      if (full.category == 'pay_option' && full.unitTypeId != null) {
        try {
          options = (await PaymentOptionRepository().getByUnitTypeId(
            full.unitTypeId!,
          )).items;
        } catch (_) {
          options = [];
        }
      }
      if (!mounted) return;
      setState(() {
        _lesson = full;
        _options = options;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _finish() async {
    if (_lesson.quizCount > 0) {
      final done = await Get.to<bool>(() => QuizView(lesson: _lesson));
      if (done == true && mounted) Navigator.of(context).pop(true);
      return;
    }
    setState(() => _saving = true);
    try {
      await _repository.markRead(_lesson.id);
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.lessonLoadFailed),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _go(int delta, int count) {
    final target = (_page + delta).clamp(0, count - 1);
    _pageController.animateToPage(
      target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final bi = Bi.of();
    final color = LessonStyle.color(_lesson.category);

    if (_loading || _failed) {
      return Scaffold(
        appBar: AppBar(title: Text(l.eLearningTitle)),
        body: Center(
          child: _failed
              ? Text(l.lessonLoadFailed)
              : const CircularProgressIndicator(),
        ),
      );
    }

    final steps = _lesson.stepCount;
    final pages = <Widget>[
      _CoverStep(lesson: _lesson, color: color),
      for (var i = 0; i < steps; i++)
        _TextStep(
          index: i,
          total: steps,
          km: _lesson.stepKm(i),
          en: _lesson.stepEn(i),
          imageUrl: _lesson.coverUrl,
          category: _lesson.category,
          color: color,
        ),
      if (_options.isNotEmpty)
        _OptionsStep(options: _options, lesson: _lesson, color: color),
      if (_lesson.videoUrl != null && _lesson.videoUrl!.isNotEmpty)
        _VideoStep(url: _lesson.videoUrl!, lesson: _lesson, color: color),
      _FinalStep(
        lesson: _lesson,
        color: color,
        saving: _saving,
        onFinish: _finish,
      ),
    ];
    final last = pages.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: BiText(
          LessonStyle.label(bi.km, _lesson.category),
          LessonStyle.label(bi.en, _lesson.category),
          kmSize: 17,
          enSize: 12,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_page + 1}/${pages.length}',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: (_page + 1) / pages.length,
                  minHeight: 6,
                  backgroundColor: color.withValues(alpha: 0.15),
                  valueColor: AlwaysStoppedAnimation(color),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _page = i),
                children: pages,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      onPressed: _page == 0
                          ? null
                          : () => _go(-1, pages.length),
                      child: BiButtonLabel(bi.km.learnBack, bi.en.learnBack),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: color,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      onPressed: _page == last
                          ? null
                          : () => _go(1, pages.length),
                      child: BiButtonLabel(
                        bi.km.learnNext,
                        bi.en.learnNext,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardShell extends StatelessWidget {
  const _CardShell({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
    child: Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    ),
  );
}

/// Picture on top of a step: the lesson image (a different part of it on each step), or a color with an icon.
class _StepImage extends StatelessWidget {
  const _StepImage({
    required this.url,
    required this.category,
    required this.color,
    required this.index,
    this.height,
  });
  final String? url;
  final String category;
  final Color color;
  final int index;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withValues(alpha: 0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(
          LessonStyle.icon(category),
          color: Colors.white.withValues(alpha: 0.9),
          size: 72,
        ),
      ),
    );
    final align = Alignment(-0.9 + (index % 4) * 0.6, 0);
    return SizedBox(
      width: double.infinity,
      height: height,
      child: url == null
          ? fallback
          : Image.network(
              url!,
              fit: BoxFit.cover,
              alignment: align,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}

class _CoverStep extends StatelessWidget {
  const _CoverStep({required this.lesson, required this.color});
  final Lesson lesson;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final bi = Bi.of();
    return _CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _StepImage(
              url: lesson.coverUrl,
              category: lesson.category,
              color: color,
              index: 1,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${LessonStyle.label(bi.km, lesson.category)} · ${LessonStyle.label(bi.en, lesson.category)}',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                BiText(
                  lesson.titleKm ?? '',
                  lesson.titleEn ?? '',
                  kmSize: 22,
                  enSize: 16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TextStep extends StatelessWidget {
  const _TextStep({
    required this.index,
    required this.total,
    required this.km,
    required this.en,
    required this.imageUrl,
    required this.category,
    required this.color,
  });
  final int index;
  final int total;
  final String km;
  final String en;
  final String? imageUrl;
  final String category;
  final Color color;

  @override
  Widget build(BuildContext context) => _CardShell(
    child: LayoutBuilder(
      builder: (context, box) {
        final imageHeight = (box.maxHeight * 0.27).clamp(130.0, 230.0);
        return Column(
          children: [
            Stack(
              children: [
                _StepImage(
                  url: imageUrl,
                  category: category,
                  color: color,
                  index: index + 2,
                  height: imageHeight,
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.35),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${index + 1} / $total',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (km.trim().isNotEmpty)
                      LessonCardText(text: km, color: color, big: true),
                    if (km.trim().isNotEmpty && en.trim().isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: color.withValues(alpha: 0.3),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: Text(
                                'EN',
                                style: TextStyle(
                                  color: color,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color: color.withValues(alpha: 0.3),
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (en.trim().isNotEmpty)
                      LessonCardText(text: en, color: color, big: false),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _OptionsStep extends StatelessWidget {
  const _OptionsStep({
    required this.options,
    required this.lesson,
    required this.color,
  });
  final List<PaymentOption> options;
  final Lesson lesson;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final bi = Bi.of();
    String line(AppLocalizations t, PaymentOption o) => [
      if (o.depositAmount != null) t.depositAmountShort('\$${o.depositAmount}'),
      if (o.loanDuration != null) t.loanDurationYearsShort('${o.loanDuration}'),
      if (o.interest != null) t.interestPercentShort('${o.interest}'),
    ].join(' · ');
    return _CardShell(
      child: Column(
        children: [
          _StepImage(
            url: lesson.coverUrl,
            category: lesson.category,
            color: color,
            index: 0,
            height: 130,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Row(
                  children: [
                    Icon(Icons.bolt_rounded, color: color),
                    const SizedBox(width: 6),
                    Expanded(
                      child: BiText(
                        bi.km.lessonLivePayOptions,
                        bi.en.lessonLivePayOptions,
                        kmSize: 20,
                        enSize: 14,
                        color: color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                for (final o in options)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          o.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          line(bi.km, o),
                          style: const TextStyle(fontSize: 14, height: 1.4),
                        ),
                        Text(
                          line(bi.en, o),
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF52657A),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoStep extends StatelessWidget {
  const _VideoStep({
    required this.url,
    required this.lesson,
    required this.color,
  });
  final String url;
  final Lesson lesson;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final bi = Bi.of();
    return _CardShell(
      child: Column(
        children: [
          _StepImage(
            url: lesson.coverUrl,
            category: lesson.category,
            color: color,
            index: 2,
            height: 220,
          ),
          Expanded(
            child: Center(
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: color,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                ),
                onPressed: () => launchUrl(
                  Uri.parse(url),
                  mode: LaunchMode.externalApplication,
                ),
                icon: const Icon(Icons.play_arrow_rounded, size: 28),
                label: BiButtonLabel(
                  bi.km.lessonWatchVideo,
                  bi.en.lessonWatchVideo,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FinalStep extends StatelessWidget {
  const _FinalStep({
    required this.lesson,
    required this.color,
    required this.saving,
    required this.onFinish,
  });
  final Lesson lesson;
  final Color color;
  final bool saving;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final bi = Bi.of();
    final hasQuiz = lesson.quizCount > 0;
    return _CardShell(
      child: Column(
        children: [
          _StepImage(
            url: lesson.coverUrl,
            category: lesson.category,
            color: color,
            index: 3,
            height: 170,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      hasQuiz ? Icons.quiz_rounded : Icons.emoji_events_rounded,
                      color: color,
                      size: 46,
                    ),
                  ),
                  const SizedBox(height: 16),
                  BiText(
                    bi.km.learnLessonComplete,
                    bi.en.learnLessonComplete,
                    kmSize: 24,
                    enSize: 16,
                    align: TextAlign.center,
                  ),
                  if (hasQuiz) ...[
                    const SizedBox(height: 8),
                    BiText(
                      bi.km.learnLessonCompleteHint,
                      bi.en.learnLessonCompleteHint,
                      kmSize: 15,
                      enSize: 13,
                      align: TextAlign.center,
                      kmWeight: FontWeight.w500,
                    ),
                  ],
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: color,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: saving ? null : onFinish,
                      icon: Icon(
                        hasQuiz
                            ? Icons.play_arrow_rounded
                            : Icons.check_rounded,
                      ),
                      label: hasQuiz
                          ? BiButtonLabel(
                              bi.km.learnStartQuiz,
                              bi.en.learnStartQuiz,
                              color: Colors.white,
                            )
                          : BiButtonLabel(
                              bi.km.learnFinishLesson,
                              bi.en.learnFinishLesson,
                              color: Colors.white,
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
