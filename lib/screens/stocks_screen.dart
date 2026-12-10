/// The stocks whose prices show above the news.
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

import 'package:material_ui/material_ui.dart';

import 'package:newspod/services/show_stocks.dart';
import 'package:newspod/services/stock_list.dart';
import 'package:newspod/widgets/find_stocks_field.dart';
import 'package:newspod/widgets/stock_tile.dart';

/// A switch to show the row of stock prices above the news, a field to find
/// stocks to add, and the stocks chosen, none to start.

class StocksScreen extends StatelessWidget {
  const StocksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([showStocks, stockList]),
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Show stock prices above the news'),
            subtitle: const Text(
              'The latest price of each stock below, and its change since '
              'the previous close, read from Yahoo Finance on each refresh.',
            ),
            value: showStocks.value,
            onChanged: showStocks.set,
          ),
          const SizedBox(height: 16),
          const FindStocksField(),
          const SizedBox(height: 16),
          if (stockList.symbols.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'No stocks yet. Find one above to add its price.',
                textAlign: TextAlign.center,
              ),
            ),
          for (final symbol in stockList.symbols) StockTile(symbol: symbol),
        ],
      ),
    );
  }
}
