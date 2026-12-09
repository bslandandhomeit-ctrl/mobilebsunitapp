import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

/// Colors, icons and names shared by the E-Learning screens.
class LessonStyle {
  LessonStyle._();

  static Color color(String category) {
    switch (category) {
      case 'product':
        return const Color(0xFF176FA8);
      case 'pay_option':
        return const Color(0xFF1F9D6B);
      case 'project_insight':
        return const Color(0xFFE08A1E);
      default:
        return const Color(0xFF7B5CC4);
    }
  }

  static IconData icon(String category) {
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

  static String label(AppLocalizations l, String category) {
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

  static const categories = ['product', 'pay_option', 'project_insight', 'faq'];

  static IconData badgeIcon(String key) {
    switch (key) {
      case 'first_lesson':
        return Icons.flag_rounded;
      case 'five_lessons':
        return Icons.menu_book_rounded;
      case 'twenty_lessons':
        return Icons.workspace_premium_rounded;
      case 'quiz_ace':
        return Icons.emoji_events_rounded;
      case 'streak_3':
        return Icons.local_fire_department_rounded;
      case 'streak_7':
        return Icons.whatshot_rounded;
      default:
        return Icons.payments_rounded;
    }
  }

  static String badgeLabel(AppLocalizations l, String key) {
    switch (key) {
      case 'first_lesson':
        return l.badgeFirstLesson;
      case 'five_lessons':
        return l.badgeFiveLessons;
      case 'twenty_lessons':
        return l.badgeTwentyLessons;
      case 'quiz_ace':
        return l.badgeQuizAce;
      case 'streak_3':
        return l.badgeStreak3;
      case 'streak_7':
        return l.badgeStreak7;
      default:
        return l.badgePayMaster;
    }
  }
}

class BadgeChip extends StatelessWidget {
  const BadgeChip({
    super.key,
    required this.badgeKey,
    required this.earned,
    this.size = 52,
  });
  final String badgeKey;
  final bool earned;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final color = earned ? const Color(0xFFF2A81D) : const Color(0xFFB9C4D0);
    return SizedBox(
      width: 78,
      child: Column(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: earned ? 0.18 : 0.25),
              border: Border.all(color: color, width: 2),
            ),
            child: Icon(
              earned
                  ? LessonStyle.badgeIcon(badgeKey)
                  : Icons.lock_outline_rounded,
              color: color,
              size: size * 0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            LessonStyle.badgeLabel(l, badgeKey),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: earned ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Khmer and English app texts side by side: Khmer first, English below.
class Bi {
  Bi._(this.km, this.en);
  final AppLocalizations km;
  final AppLocalizations en;

  static Bi of() => Bi._(
    lookupAppLocalizations(const Locale('km')),
    lookupAppLocalizations(const Locale('en')),
  );
}

/// Khmer text (bold) with the English text below it (smaller). Shows one line when they are the same or one is empty.
class BiText extends StatelessWidget {
  const BiText(
    this.km,
    this.en, {
    super.key,
    this.kmSize = 18,
    this.enSize = 14,
    this.color,
    this.align = TextAlign.start,
    this.kmWeight = FontWeight.w800,
    this.maxLines,
  });
  final String km;
  final String en;
  final double kmSize;
  final double enSize;
  final Color? color;
  final TextAlign align;
  final FontWeight kmWeight;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final k = km.trim();
    final e = en.trim();
    final ink = color ?? const Color(0xFF172B42);
    final cross = align == TextAlign.center
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    if (k.isEmpty || k == e) {
      return Text(
        k.isEmpty ? e : k,
        textAlign: align,
        maxLines: maxLines,
        overflow: maxLines == null ? null : TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: kmSize,
          fontWeight: kmWeight,
          color: ink,
          height: 1.4,
        ),
      );
    }
    if (e.isEmpty) {
      return Text(
        k,
        textAlign: align,
        maxLines: maxLines,
        overflow: maxLines == null ? null : TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: kmSize,
          fontWeight: kmWeight,
          color: ink,
          height: 1.4,
        ),
      );
    }
    return Column(
      crossAxisAlignment: cross,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          k,
          textAlign: align,
          maxLines: maxLines,
          overflow: maxLines == null ? null : TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: kmSize,
            fontWeight: kmWeight,
            color: ink,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          e,
          textAlign: align,
          maxLines: maxLines,
          overflow: maxLines == null ? null : TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: enSize,
            fontWeight: FontWeight.w500,
            color: ink.withValues(alpha: 0.72),
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

/// Text of one lesson card: first line = bold heading; "Label: value" lines have a bold label; "- " lines are bullets.
class LessonCardText extends StatelessWidget {
  const LessonCardText({
    super.key,
    required this.text,
    required this.color,
    this.big = true,
  });
  final String text;
  final Color color;
  final bool
  big; // true = Khmer block (larger), false = English block (smaller, softer)

  static final _sep = RegExp(r'^(.{1,36}?)(៖|:)(\s|$)');

  @override
  Widget build(BuildContext context) {
    final lines = text
        .split('\n')
        .map((e) => e.trimRight())
        .where((e) => e.trim().isNotEmpty)
        .toList();
    if (lines.isEmpty) return const SizedBox.shrink();
    final ink = big ? const Color(0xFF172B42) : const Color(0xFF52657A);
    final body = big ? 17.0 : 15.0;
    final children = <Widget>[
      Text(
        lines.first,
        style: TextStyle(
          fontSize: big ? 24 : 18,
          fontWeight: FontWeight.w800,
          color: big ? color : ink,
          height: 1.35,
        ),
      ),
      SizedBox(height: big ? 10 : 6),
    ];
    for (final raw in lines.skip(1)) {
      var line = raw.trim();
      final bullet = line.startsWith('- ');
      if (bullet) line = line.substring(2);
      final m = _sep.firstMatch(line);
      final span = m == null
          ? TextSpan(
              text: line,
              style: TextStyle(fontSize: body, color: ink, height: 1.55),
            )
          : TextSpan(
              style: TextStyle(fontSize: body, color: ink, height: 1.55),
              children: [
                TextSpan(
                  text: '${m.group(1)}${m.group(2)} ',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                TextSpan(text: line.substring(m.end).trimLeft()),
              ],
            );
      children.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: bullet
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 9, right: 10),
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Expanded(child: Text.rich(span)),
                  ],
                )
              : Text.rich(span),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }
}

/// Label of a button: Khmer (bold) above English (small).
class BiButtonLabel extends StatelessWidget {
  const BiButtonLabel(this.km, this.en, {super.key, this.color});
  final String km;
  final String en;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? DefaultTextStyle.of(context).style.color;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          km,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 16,
            color: c,
            height: 1.3,
          ),
        ),
        Text(en, style: TextStyle(fontSize: 12, color: c, height: 1.2)),
      ],
    );
  }
}
