import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bs_contract_flutter/features/projects/models/unit.dart';
import 'package:bs_contract_flutter/features/projects/views/unit_info_list.dart';

Widget _app(Unit unit) => MaterialApp(
  home: Scaffold(
    body: SingleChildScrollView(child: UnitInfoList(unit: unit)),
  ),
);

void main() {
  testWidgets('shows price, then price after discount', (tester) async {
    await tester.pumpWidget(
      _app(Unit(id: 1, code: 'A-1', price: 90000, promotionAmount: 3000)),
    );
    expect(find.text(r'$90,000'), findsOneWidget);
    expect(find.text('តម្លៃក្រោយបញ្ចុះ'), findsOneWidget);
    expect(find.text(r'$87,000'), findsOneWidget);
  });

  testWidgets('no discount row without a promotion', (tester) async {
    await tester.pumpWidget(_app(Unit(id: 1, code: 'A-1', price: 90000)));
    expect(find.text('តម្លៃក្រោយបញ្ចុះ'), findsNothing);
  });
}
