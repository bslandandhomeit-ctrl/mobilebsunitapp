import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/widgets/app_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../more/views/loan_calculator_view.dart';
import '../models/unit.dart';

/// Quick loan calculator for one unit: starts from its price (after discount
/// when there is a promotion) and shows only the monthly payment.
Future<void> showUnitLoanSheet(BuildContext context, Unit unit) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => UnitLoanSheet(unit: unit),
    );

class UnitLoanSheet extends StatefulWidget {
  const UnitLoanSheet({super.key, required this.unit});

  final Unit unit;

  @override
  State<UnitLoanSheet> createState() => _UnitLoanSheetState();
}

class _UnitLoanSheetState extends State<UnitLoanSheet> {
  late final _price = TextEditingController(
    text: _plain(widget.unit.promotionPrice ?? widget.unit.price),
  );
  final _down = TextEditingController();
  final _interest = TextEditingController();
  final _months = TextEditingController();
  double? _monthly;
  bool _invalid = false;

  static String _plain(double? value) => value == null
      ? ''
      : value == value.roundToDouble()
      ? value.toStringAsFixed(0)
      : value.toStringAsFixed(2);

  static double? _number(TextEditingController field) {
    final text = field.text.replaceAll(',', '').trim();
    return text.isEmpty ? 0 : double.tryParse(text);
  }

  void _calculate() {
    FocusScope.of(context).unfocus();
    final price = _number(_price);
    final down = _number(_down);
    final interest = _number(_interest);
    final months = int.tryParse(_months.text.trim());
    final valid =
        price != null &&
        down != null &&
        interest != null &&
        months != null &&
        months > 0 &&
        down >= 0 &&
        interest >= 0 &&
        price - down > 0;
    setState(() {
      _invalid = !valid;
      _monthly = valid
          ? monthlyLoanPayment(price - down, interest, months)
          : null;
    });
  }

  // An old result must not stay on screen once a number is changed.
  void _changed(String _) {
    if (_monthly != null || _invalid) {
      setState(() {
        _monthly = null;
        _invalid = false;
      });
    }
  }

  @override
  void dispose() {
    _price.dispose();
    _down.dispose();
    _interest.dispose();
    _months.dispose();
    super.dispose();
  }

  Widget _field(String label, TextEditingController controller) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: controller,
      onChanged: _changed,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        // Above the keyboard, or else above the phone's navigation buttons.
        20 +
            math.max(
              MediaQuery.viewInsetsOf(context).bottom,
              MediaQuery.viewPaddingOf(context).bottom,
            ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${l.loanCalculator} · ${widget.unit.code}',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 14),
          _field(
            widget.unit.promotionPrice == null
                ? l.unitPriceLabel
                : l.priceAfterDiscount,
            _price,
          ),
          _field(l.downPaymentAmountLabel, _down),
          _field(l.annualInterestRate, _interest),
          _field(l.numberOfMonths, _months),
          FilledButton(onPressed: _calculate, child: Text(l.calculate)),
          if (_invalid)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                l.loanInputError,
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ),
          if (_monthly != null)
            Padding(
              padding: const EdgeInsets.only(top: 18),
              child: Column(
                children: [
                  Text(l.monthlyPayment),
                  const SizedBox(height: 4),
                  Text(
                    formatUsd(_monthly!),
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: theme.colorScheme.primary,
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
