/// A stock found by a search, to add.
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

import 'package:markdown_tooltip/markdown_tooltip.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solidui/solidui.dart';

import 'package:newspod/models/found_stock.dart';
import 'package:newspod/services/stock_list.dart';

/// [found] by its symbol, name and exchange, with a button to add it, or a
/// tick when it is already added.

class FoundStockTile extends StatelessWidget {
  const FoundStockTile({super.key, required this.found});

  /// The stock found.

  final FoundStock found;

  Future<void> _add(BuildContext context) async {
    await stockList.add(found.symbol);
    if (!context.mounted) return;

    showPositiveSnackBar(context, 'Added ${found.symbol}.');
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.show_chart),
      title: Text(found.symbol),
      subtitle: Text(
        [found.name, found.exchange].where((s) => s.isNotEmpty).join(' · '),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: stockList.containsKey(found.symbol)
          ? MarkdownTooltip(
              message: """

**Added**

This stock's price already shows above the news.

""",
              child: const Icon(Icons.check),
            )
          : MarkdownTooltip(
              message: """

**Add Stock**

Show this stock's price, and its change since the previous close, in the
row above the news.

""",
              child: TextButton(
                onPressed: () => _add(context),
                child: const Text('Add'),
              ),
            ),
    );
  }
}
