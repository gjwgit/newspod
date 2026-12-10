/// Find stocks by a company name or a symbol.
//
// Time-stamp: <>
//
/// Copyright (C) 2026, Togaware Pty Ltd
///
/// Licensed under the GNU General Public License, Version 3 (the "License").
///
/// License: https://opensource.org/license/gpl-3-0.
//
// This program is free software: you can redistribute it and/or modify it under
// the terms of the GNU General Public License as published by the Free Software
// Foundation, either version 3 of the License, or (at your option) any later
// version.
//
// This program is distributed in the hope that it will be useful, but WITHOUT
// ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
// FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more
// details.
//
// You should have received a copy of the GNU General Public License along with
// this program.  If not, see <https://opensource.org/license/gpl-3-0>.
///
/// Authors: Graham Williams

library;

import 'dart:convert';

import 'package:newspod/models/found_stock.dart';
import 'package:newspod/services/fetch_feed.dart';

/// Finds the stocks for what was typed.

typedef StockFinder = Future<List<FoundStock>> Function(String text);

/// The stocks and indexes Yahoo Finance matches to [text], a company's name
/// or a symbol, best first. Throws a [FormatException] saying so when
/// nothing is found.

Future<List<FoundStock>> findStocks(
  String text, {
  Future<String> Function(String url) read = fetchText,
}) async {
  final search = Uri.https('query1.finance.yahoo.com', '/v1/finance/search', {
    'q': text.trim(),
    'quotesCount': '10',
    'newsCount': '0',
  });
  final json = jsonDecode(await read(search.toString())) as Map;
  final found = [
    for (final quote in (json['quotes'] as List?) ?? const [])
      if (quote is Map<String, dynamic> && quote['symbol'] is String)
        FoundStock.fromJson(quote),
  ];

  if (found.isEmpty) {
    throw const FormatException(
      'No stocks were found. Try another name, or a symbol like BHP.AX.',
    );
  }

  return found;
}
