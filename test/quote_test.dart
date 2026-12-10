/// Tests for reading and showing a stock's price.

library;

import 'package:flutter_test/flutter_test.dart';

import 'package:newspod/models/quote.dart';

void main() {
  test('the price and previous close are read from the chart', () {
    final quote = Quote.fromChart({
      'chart': {
        'result': [
          {
            'meta': {'regularMarketPrice': 57.8, 'chartPreviousClose': 58.1},
          },
        ],
      },
    });

    expect(quote.price, 57.8);
    expect(quote.previous, 58.1);
  });

  test('the change shows signed, to two places', () {
    expect(const Quote(price: 1234.5, previous: 1200).priceText, '1,234.50');
    expect(const Quote(price: 110, previous: 100).changeText, '+10.00%');
    expect(const Quote(price: 99, previous: 100).changeText, '-1.00%');
  });

  test('with no previous close there is no change', () {
    expect(const Quote(price: 10).change, isNull);
    expect(const Quote(price: 10, previous: 0).changeText, '');
  });
}
