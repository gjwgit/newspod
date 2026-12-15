/// The latest prices of the stocks.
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

import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:newspod/models/quote.dart';
import 'package:newspod/services/device_switch.dart';
import 'package:newspod/services/fetch_quote.dart';
import 'package:newspod/services/show_stocks.dart';
import 'package:newspod/services/stock_list.dart';

/// The latest price of each stock, read again on [refresh] and whenever the
/// stocks change or the prices are turned on. Nothing is fetched while the
/// prices are not shown.

class StockQuotes extends ChangeNotifier {
  StockQuotes(this._list, this._show, [this._fetch = fetchQuote]) {
    _list.addListener(refresh);
    _show.addListener(refresh);
  }

  final StockList _list;
  final DeviceSwitch _show;
  final QuoteFetcher _fetch;

  /// The prices read, by symbol. A symbol that could not be read is missing.

  Map<String, Quote> quotes = const {};

  /// Bring the stocks up to date with the Pod and, when shown, read their
  /// prices.

  Future<void> refresh() async {
    unawaited(_list.sync());
    if (!_show.value) return;

    final symbols = _list.symbols;
    final read = await Future.wait(symbols.map(_read));

    quotes = {for (final (i, symbol) in symbols.indexed) symbol: ?read[i]};
    notifyListeners();
  }

  Future<Quote?> _read(String symbol) async {
    try {
      return await _fetch(symbol);
    } catch (e) {
      debugPrint('[StockQuotes] $symbol not read: $e');
      return null;
    }
  }
}

/// The app's one set of prices.

final stockQuotes = StockQuotes(stockList, showStocks);
