/// Tests for one stock in the row of prices.

library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:newspod/models/quote.dart';
import 'package:newspod/widgets/stock_chip.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('the symbol, price and change show', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const StockChip(
          symbol: 'BHP.AX',
          quote: Quote(price: 57.8, previous: 58.1),
        ),
      ),
    );

    expect(find.text('BHP.AX'), findsOneWidget);
    expect(find.text('57.80'), findsOneWidget);
    expect(find.text('-0.52%'), findsOneWidget);
  });

  testWidgets('a price not read shows a dash', (tester) async {
    await tester.pumpWidget(_wrap(const StockChip(symbol: 'NOPE')));

    expect(find.text('NOPE'), findsOneWidget);
    expect(find.text('—'), findsOneWidget);
  });

  testWidgets('it can be tapped, to open its page', (tester) async {
    await tester.pumpWidget(_wrap(const StockChip(symbol: 'AAPL')));

    expect(find.byType(InkWell), findsOneWidget);
  });
}
