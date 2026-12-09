import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/widgets/app_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../projects/data/payment_option_repository.dart';
import '../../projects/models/payment_option.dart';
import '../data/lesson_repository.dart';
import '../models/lesson.dart';

class LessonDetailView extends StatefulWidget {
  const LessonDetailView({super.key, required this.lesson});
  final Lesson lesson;

  @override
  State<LessonDetailView> createState() => _LessonDetailViewState();
}

class _LessonDetailViewState extends State<LessonDetailView> {
  final _repository = LessonRepository();
  late Lesson _lesson;
  bool _loading = true;
  bool _failed = false;
  bool _saving = false;
  List<PaymentOption> _options = [];

  @override
  void initState() {
    super.initState();
    _lesson = widget.lesson;
    _load();
  }

  Future<void> _load() async {
    try {
      final full = await _repository.getLesson(_lesson.id);
      List<PaymentOption> options = [];
      // A Pay Option lesson shows the LIVE payment options of its unit type.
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

  Future<void> _markDone() async {
    setState(() => _saving = true);
    try {
      await _repository.markRead(_lesson.id);
      if (!mounted) return;
      setState(() => _lesson = _lesson.copyWith(read: true));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.lessonLoadFailed)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    return AppPage(
      appBar: AppBar(title: Text(l.eLearningTitle)),
      bottomNavigationBar: _loading || _failed
          ? null
          : SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                child: FilledButton.icon(
                  onPressed: _lesson.read || _saving ? null : _markDone,
                  icon: Icon(
                    _lesson.read
                        ? Icons.check_circle
                        : Icons.check_circle_outline,
                  ),
                  label: Text(_lesson.read ? l.lessonDone : l.lessonMarkDone),
                ),
              ),
            ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _failed
          ? AppEmptyState(message: l.lessonLoadFailed)
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: [
                if (_lesson.coverUrl != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        _lesson.coverUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                Text(
                  _lesson.title(lang),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                if (_lesson.body(lang).isNotEmpty)
                  SelectableText(
                    _lesson.body(lang),
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(height: 1.5),
                  ),
                if (_options.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  AppSectionTitle(l.lessonLivePayOptions),
                  for (final o in _options)
                    Card(
                      child: ListTile(
                        title: Text(o.name),
                        subtitle: Text(
                          [
                            if (o.depositAmount != null)
                              l.depositAmountShort('\$${o.depositAmount}'),
                            if (o.loanDuration != null)
                              l.loanDurationYearsShort('${o.loanDuration}'),
                            if (o.interest != null)
                              l.interestPercentShort('${o.interest}'),
                          ].join(' · '),
                        ),
                      ),
                    ),
                ],
                if (_lesson.videoUrl != null &&
                    _lesson.videoUrl!.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: () => launchUrl(
                      Uri.parse(_lesson.videoUrl!),
                      mode: LaunchMode.externalApplication,
                    ),
                    icon: const Icon(Icons.play_circle_outline),
                    label: Text(l.lessonWatchVideo),
                  ),
                ],
              ],
            ),
    );
  }
}
