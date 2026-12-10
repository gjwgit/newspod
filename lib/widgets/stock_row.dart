/// The row of stock prices above the news.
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
import 'package:newspod/services/stock_quotes.dart';
import 'package:newspod/widgets/stock_chip.dart';

/// The stocks chosen under Settings, each with its latest price, in a row
/// that scrolls sideways. Nothing shows when the prices are turned off or no
/// stocks are chosen.

class StockRow extends StatelessWidget {
  const StockRow({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([showStocks, stockList, stockQuotes]),
      builder: (context, _) {
        final symbols = stockList.symbols;
        if (!showStocks.value || symbols.isEmpty) return const SizedBox();

        return SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemCount: symbols.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, i) => StockChip(
              symbol: symbols[i],
              quote: stockQuotes.quotes[symbols[i]],
            ),
          ),
        );
      },
    );
  }
}
