/// Tests for the field to find stocks.

library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:newspod/models/found_stock.dart';
import 'package:newspod/widgets/find_stocks_field.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

Future<List<FoundStock>> _find(String text) async {
  if (text == 'nothing') throw const FormatException('No stocks were found.');

  return const [
    FoundStock(
      symbol: 'CBA.AX',
      name: 'Commonwealth Bank of Australia',
      exchange: 'Australian',
    ),
  ];
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('a name finds stocks, each with Add', (tester) async {
    await tester.pumpWidget(_wrap(const FindStocksField(find: _find)));
    await tester.enterText(find.byType(TextField), 'commonwealth bank');
    await tester.tap(find.text('Find'));
    await tester.pumpAndSettle();

    expect(find.text('CBA.AX'), findsOneWidget);
    expect(
      find.text('Commonwealth Bank of Australia · Australian'),
      findsOneWidget,
    );
    expect(find.text('Add'), findsOneWidget);
  });

  testWidgets('nothing found shows under the field', (tester) async {
    await tester.pumpWidget(_wrap(const FindStocksField(find: _find)));
    await tester.enterText(find.byType(TextField), 'nothing');
    await tester.tap(find.text('Find'));
    await tester.pumpAndSettle();

    expect(find.text('No stocks were found.'), findsOneWidget);
  });

  testWidgets('an empty field asks for a name', (tester) async {
    await tester.pumpWidget(_wrap(const FindStocksField(find: _find)));
    await tester.tap(find.text('Find'));
    await tester.pump();

    expect(
      find.text('Enter a company name, or a symbol like BHP.AX.'),
      findsOneWidget,
    );
  });
}
