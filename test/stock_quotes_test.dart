/// Tests for reading the prices of the stocks.

library;

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:newspod/models/quote.dart';
import 'package:newspod/services/device_switch.dart';
import 'package:newspod/services/stock_list.dart';
import 'package:newspod/services/stock_quotes.dart';

void main() {
  late StockList list;
  late DeviceSwitch show;
  late List<String> asked;

  // Prices as the fake fetcher answers them, by symbol.

  Future<Quote> fetch(String symbol) async {
    asked.add(symbol);
    if (symbol == 'BAD') throw const FormatException('No such symbol.');

    return const Quote(price: 10, previous: 8);
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    list = StockList(connected: () async => false);
    show = DeviceSwitch('newspod_show_stocks');
    asked = [];
    await list.add('AAPL');
    await list.add('BAD');
  });

  test('nothing is fetched while the prices are not shown', () async {
    final quotes = StockQuotes(list, show, fetch);
    await quotes.refresh();

    expect(asked, isEmpty);
    expect(quotes.quotes, isEmpty);
  });

  test('when shown each is read, and one that fails is missing', () async {
    final quotes = StockQuotes(list, show, fetch);
    await show.set(true);
    await quotes.refresh();

    expect(asked, containsAll(['AAPL', 'BAD']));
    expect(quotes.quotes.keys, ['AAPL']);
    expect(quotes.quotes['AAPL']!.changeText, '+25.00%');
  });

  test('whether to show is saved and read back, off to start', () async {
    expect(show.value, isFalse);
    await show.set(true);

    final again = DeviceSwitch('newspod_show_stocks');
    await again.load();

    expect(again.value, isTrue);
  });

  test('there are no stocks to start', () async {
    SharedPreferences.setMockInitialValues({});
    final fresh = StockList(connected: () async => false);
    await fresh.load();

    expect(fresh.symbols, isEmpty);
  });
}
