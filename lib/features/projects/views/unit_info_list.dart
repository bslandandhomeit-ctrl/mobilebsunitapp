import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/app_ui.dart';
import '../models/unit.dart';

/// Unit information as one short list (like the old app), so sales staff can
/// capture the picture, price and details in a single screenshot. Always in
/// Khmer with the old app's wording, because the picture is sent to customers.
class UnitInfoList extends StatelessWidget {
  const UnitInfoList({super.key, required this.unit});
  final Unit unit;

  static const _promotionColor = Color(0xFFD32F2F);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    String number(double n) => NumberFormat('0.##').format(n);
    String count(double? n) => n == null || n <= 0 ? 'N/A' : number(n);
    String size(double? width, double? length, double? area) {
      final hasSides =
          width != null && length != null && width > 0 && length > 0;
      final total = area != null && area > 0
          ? area
          : (hasSides ? width * length : null);
      if (total == null) return 'N/A';
      final text = '${number(total)}m²';
      return hasSides ? '(${number(width)} × ${number(length)}) $text' : text;
    }

    String money(double value) => value == value.roundToDouble()
        ? formatUsdWhole(value)
        : formatUsd(value);

    final promotionPrice = unit.promotionPrice;
    final validUntil = unit.promotionValidUntil();
    final bold = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      color: theme.colorScheme.onSurface,
    );

    final rows = <(String, Widget)>[
      (
        'តម្លៃ',
        Text(unit.price == null ? 'N/A' : money(unit.price!), style: bold),
      ),
      if (promotionPrice != null)
        (
          'តម្លៃក្រោយបញ្ចុះ',
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                money(promotionPrice),
                style: bold.copyWith(fontSize: 17, color: _promotionColor),
              ),
              Text(
                'បញ្ចុះ ${money(unit.promotionAmount!)} ដល់ '
                '${DateFormat('dd-MM-yyyy').format(validUntil!)}',
                textAlign: TextAlign.end,
                style: const TextStyle(fontSize: 12, color: _promotionColor),
              ),
            ],
          ),
        ),
    ];
    final texts = <(String, String)>[
      ('លេខអចលនទ្រព្យ', unit.code),
      ('គម្រោង', unit.projectNameKm ?? unit.projectName ?? 'N/A'),
      ('ប្រភេទអចលនទ្រព្យ', unit.unitTypeName ?? 'N/A'),
      (
        'ទំហំផ្ទះ',
        size(unit.buildingWidth, unit.buildingLength, unit.buildingArea),
      ),
      ('ទំហំដី', size(unit.landWidth, unit.landLength, unit.landArea)),
      if (unit.floor?.isNotEmpty == true) ('ជាន់', unit.floor!),
      ('# បន្ទប់គេង', count(unit.bedrooms)),
      ('# បន្ទប់ទឹក', count(unit.bathrooms)),
      ('# បន្ទប់ទទួលភ្ញៀវ', count(unit.livingRooms)),
      ('# ផ្ទះបាយ', count(unit.kitchens)),
      ('# អាងទឹក', count(unit.swimmingPools)),
    ];
    rows.addAll([
      // Empty facts are left out so the list fits in one screenshot.
      for (final (label, value) in texts.where((row) => row.$2 != 'N/A'))
        (
          label,
          Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
    ]);

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 2),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('ព័ត៌មាន', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  // The label takes only what it needs (never over half the
                  // screen), leaving the room to long project names.
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.sizeOf(context).width * .4,
                    ),
                    child: Text(
                      rows[i].$1,
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: rows[i].$2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
