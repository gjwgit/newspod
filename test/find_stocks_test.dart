/// Tests for finding stocks by a company name or a symbol.

library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:newspod/services/find_stocks.dart';

void main() {
  test('the matches are read, best first, with name and exchange', () async {
    late String asked;
    final found = await findStocks(
      'commonwealth bank',
      read: (url) async {
        asked = url;
        return jsonEncode({
          'quotes': [
            {
              'symbol': 'CBA.AX',
              'shortname': 'CWLTH BANK FPO [CBA]',
              'longname': 'Commonwealth Bank of Australia',
              'exchDisp': 'Australian',
            },
            {'symbol': 'CMWAY', 'shortname': 'Commonwealth Bank'},
            {'index': 'news', 'name': 'not a quote'},
          ],
        });
      },
    );

    expect(asked, contains('q=commonwealth+bank'));
    expect(found.map((s) => s.symbol), ['CBA.AX', 'CMWAY']);
    expect(found.first.name, 'Commonwealth Bank of Australia');
    expect(found.first.exchange, 'Australian');
    expect(found.last.name, 'Commonwealth Bank');
    expect(found.last.exchange, '');
  });

  test('nothing found says so', () async {
    expect(
      () => findStocks('zzzz', read: (_) async => jsonEncode({'quotes': []})),
      throwsA(isA<FormatException>()),
    );
  });
}
