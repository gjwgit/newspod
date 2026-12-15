/// A field to find stocks by company name or symbol.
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

import 'package:newspod/models/found_stock.dart';
import 'package:newspod/services/find_stocks.dart';
import 'package:newspod/services/stock_list.dart';
import 'package:newspod/widgets/find_field.dart';
import 'package:newspod/widgets/found_stock_tile.dart';

/// A company's name or a stock's symbol, and the stocks found, each to add.
/// What is wrong shows under the field until it is edited.

class FindStocksField extends StatelessWidget {
  const FindStocksField({super.key, this.find = findStocks});

  /// How the stocks are found, replaced in tests.

  final StockFinder find;

  @override
  Widget build(BuildContext context) {
    return FindField<FoundStock>(
      find: find,
      label: 'Find stocks',
      hint: 'Commonwealth Bank, BHP.AX, or ASX 200',
      empty: 'Enter a company name, or a symbol like BHP.AX.',
      tooltip: """

**Find Stocks**

Give a company's name, an index like ASX 200, or a symbol. It is sent to
Yahoo Finance, which lists the stocks and indexes that match, each on the
exchanges it trades on.

""",
      added: stockList,
      tileOf: (found) =>
          FoundStockTile(key: ValueKey(found.symbol), found: found),
    );
  }
}
