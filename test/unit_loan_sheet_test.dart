import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bs_contract_flutter/features/projects/models/unit.dart';
import 'package:bs_contract_flutter/features/projects/views/unit_loan_sheet.dart';
import 'package:bs_contract_flutter/l10n/app_localizations.dart';

void main() {
  testWidgets('monthly payment appears only after Calculate', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: UnitLoanSheet(
            unit: Unit(id: 1, code: 'A-1', price: 90000, promotionAmount: 3000),
          ),
        ),
      ),
    );
    // Starts from the price after discount.
    expect(find.text('87000'), findsOneWidget);
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(1), '27000');
    await tester.enterText(fields.at(2), '12');
    await tester.enterText(fields.at(3), '120');
    await tester.pump();
    expect(find.text('Monthly payment'), findsNothing);

    await tester.tap(find.text('Calculate'));
    await tester.pump();
    expect(find.text('Monthly payment'), findsOneWidget);
    // 60,000 over 120 months at 12% a year.
    expect(find.text(r'$860.83'), findsOneWidget);

    await tester.enterText(fields.at(3), '60');
    await tester.pump();
    expect(find.text('Monthly payment'), findsNothing);
  });
}
