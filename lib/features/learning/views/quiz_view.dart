import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../data/lesson_repository.dart';
import '../models/learning_summary.dart';
import '../models/lesson.dart';
import '../models/quiz.dart';
import 'learning_widgets.dart';

/// Short quiz after a lesson: one question at a time, then the score, points and new badges.
class QuizView extends StatefulWidget {
  const QuizView({super.key, required this.lesson});
  final Lesson lesson;

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  final _repository = LessonRepository();
  List<QuizQuestion> _questions = [];
  List<int> _answers = [];
  LearningSummary? _before;
  QuizResult? _result;
  int _index = 0;
  bool _loading = true;
  bool _failed = false;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
      _result = null;
      _index = 0;
    });
    try {
      final questions = await _repository.getQuiz(widget.lesson.id);
      final before = await _repository.getSummary();
      if (!mounted) return;
      setState(() {
        _questions = questions;
        _answers = List.filled(questions.length, -1);
        _before = before;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _submit() async {
    setState(() => _submitting = true);
    try {
      final result = await _repository.submitQuiz(widget.lesson.id, _answers);
      if (!mounted) return;
      setState(() => _result = result);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.lessonLoadFailed)),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final color = LessonStyle.color(widget.lesson.category);
    return Scaffold(
      appBar: AppBar(
        title: BiText(
          Bi.of().km.learnQuizTitle,
          Bi.of().en.learnQuizTitle,
          kmSize: 18,
          enSize: 12,
        ),
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _failed || _questions.isEmpty
            ? Center(child: Text(l.lessonLoadFailed))
            : _result != null
            ? _ResultView(
                result: _result!,
                questions: _questions,
                answers: _answers,
                before: _before,
                color: color,
                onRetry: _load,
                onDone: () => Navigator.of(context).pop(true),
              )
            : _questionView(context, color),
      ),
    );
  }

  Widget _questionView(BuildContext context, Color color) {
    final bi = Bi.of();
    final q = _questions[_index];
    final isLast = _index == _questions.length - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: (_index + 1) / _questions.length,
              minHeight: 8,
              backgroundColor: color.withValues(alpha: 0.15),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${_index + 1} / ${_questions.length}',
            style: TextStyle(color: color, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          BiText(
            q.questionKm ?? '',
            q.questionEn ?? '',
            kmSize: 22,
            enSize: 16,
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: [
                for (var i = 0; i < q.options.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => setState(() => _answers[_index] = i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 18,
                        ),
                        decoration: BoxDecoration(
                          color: _answers[_index] == i
                              ? color.withValues(alpha: 0.12)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: _answers[_index] == i
                                ? color
                                : const Color(0xFFDCE5EF),
                            width: _answers[_index] == i ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _answers[_index] == i
                                    ? color
                                    : color.withValues(alpha: 0.12),
                              ),
                              child: Text(
                                String.fromCharCode(65 + i),
                                style: TextStyle(
                                  color: _answers[_index] == i
                                      ? Colors.white
                                      : color,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                q.options[i],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: color,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: _answers[_index] < 0 || _submitting
                  ? null
                  : () {
                      if (isLast) {
                        _submit();
                      } else {
                        setState(() => _index++);
                      }
                    },
              child: _submitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : BiButtonLabel(
                      isLast ? bi.km.learnSubmit : bi.km.learnNext,
                      isLast ? bi.en.learnSubmit : bi.en.learnNext,
                      color: Colors.white,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({
    required this.result,
    required this.questions,
    required this.answers,
    required this.before,
    required this.color,
    required this.onRetry,
    required this.onDone,
  });
  final QuizResult result;
  final List<QuizQuestion> questions;
  final List<int> answers;
  final LearningSummary? before;
  final Color color;
  final VoidCallback onRetry;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final bi = Bi.of();
    final good = result.passed
        ? const Color(0xFF1F9D6B)
        : const Color(0xFFE08A1E);
    final newBadges = result.summary.earnedKeys.difference(
      before?.earnedKeys ?? <String>{},
    );
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: good.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Icon(
                result.passed
                    ? Icons.celebration_rounded
                    : Icons.refresh_rounded,
                color: good,
                size: 64,
              ),
              const SizedBox(height: 10),
              BiText(
                result.passed ? bi.km.learnQuizPassed : bi.km.learnQuizFailed,
                result.passed ? bi.en.learnQuizPassed : bi.en.learnQuizFailed,
                kmSize: 22,
                enSize: 15,
                align: TextAlign.center,
              ),
              const SizedBox(height: 14),
              BiText(
                bi.km.learnScoreLabel,
                bi.en.learnScoreLabel,
                kmSize: 15,
                enSize: 13,
                align: TextAlign.center,
                kmWeight: FontWeight.w600,
              ),
              Text(
                '${result.score} / ${result.total}',
                style: TextStyle(
                  color: good,
                  fontSize: 44,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              BiText(
                '${result.summary.points} ${bi.km.learnPoints}',
                '${result.summary.points} ${bi.en.learnPoints}',
                kmSize: 16,
                enSize: 13,
                align: TextAlign.center,
              ),
            ],
          ),
        ),
        if (newBadges.isNotEmpty) ...[
          const SizedBox(height: 18),
          BiText(
            bi.km.learnNewBadge,
            bi.en.learnNewBadge,
            kmSize: 18,
            enSize: 13,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              for (final k in newBadges)
                BadgeChip(badgeKey: k, earned: true, size: 60),
            ],
          ),
        ],
        const SizedBox(height: 18),
        for (var i = 0; i < questions.length && i < result.results.length; i++)
          _ReviewTile(
            question: questions[i],
            answer: answers[i],
            result: result.results[i],
          ),
        const SizedBox(height: 12),
        if (!result.passed)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              onPressed: onRetry,
              child: BiButtonLabel(bi.km.learnTryAgain, bi.en.learnTryAgain),
            ),
          ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.symmetric(vertical: 10),
          ),
          onPressed: onDone,
          child: BiButtonLabel(
            bi.km.learnBackToLessons,
            bi.en.learnBackToLessons,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({
    required this.question,
    required this.answer,
    required this.result,
  });
  final QuizQuestion question;
  final int answer;
  final QuizAnswerResult result;

  @override
  Widget build(BuildContext context) {
    final bi = Bi.of();
    final ok = result.correct;
    final c = ok ? const Color(0xFF1F9D6B) : const Color(0xFFB42338);
    final ci = result.correctIndex;
    final rightEn = ci < question.options.length ? question.options[ci] : '';
    final rightKm = question.optionKm(ci);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  ok ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  color: c,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: BiText(
                    ok ? bi.km.learnCorrect : bi.km.learnWrong,
                    ok ? bi.en.learnCorrect : bi.en.learnWrong,
                    kmSize: 16,
                    enSize: 12,
                    color: c,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            BiText(
              question.questionKm ?? '',
              question.questionEn ?? '',
              kmSize: 16,
              enSize: 13,
              kmWeight: FontWeight.w700,
            ),
            if (!ok)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '✓ ',
                      style: TextStyle(
                        color: Color(0xFF1F9D6B),
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    Expanded(
                      child: BiText(
                        rightKm,
                        rightEn,
                        kmSize: 16,
                        enSize: 13,
                        color: const Color(0xFF1F9D6B),
                      ),
                    ),
                  ],
                ),
              ),
            if ((result.explanationKm ?? '').trim().isNotEmpty ||
                (result.explanationEn ?? '').trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: BiText(
                  result.explanationKm ?? '',
                  result.explanationEn ?? '',
                  kmSize: 14,
                  enSize: 12,
                  kmWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
