/// Fetch the latest price of a stock from the web.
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

import 'package:newspod/models/quote.dart';
import 'package:newspod/services/fetch_feed.dart';

/// Reads the latest price of a symbol.

typedef QuoteFetcher = Future<Quote> Function(String symbol);

/// Fetch the latest price of [symbol], like BHP.AX or ^AXJO, from Yahoo
/// Finance, which needs no key. An unknown symbol is an error.

Future<Quote> fetchQuote(String symbol) async {
  final url =
      'https://query1.finance.yahoo.com/v8/finance/chart/'
      '${Uri.encodeComponent(symbol)}?range=1d&interval=1d';

  return Quote.fromChart(jsonDecode(await fetchText(url)));
}
