/// One stock in the list of stocks under Settings.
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

import 'package:newspod/services/stock_list.dart';

/// A stock by its symbol, and a button to remove it, with Undo.

class StockTile extends StatelessWidget {
  const StockTile({super.key, required this.symbol});

  /// The stock's symbol.

  final String symbol;

  Future<void> _remove(BuildContext context) async {
    final at = await stockList.removeKey(symbol);
    if (!context.mounted) return;

    showPositiveSnackBar(
      context,
      'Removed $symbol.',
      actionLabel: 'Undo',
      onAction: () => stockList.add(symbol, at: at),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.show_chart),
      title: Text(symbol),
      trailing: MarkdownTooltip(
        message: """

**Remove**

Stop showing this stock's price above the news. Undo puts it back.

""",
        child: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: () => _remove(context),
        ),
      ),
    );
  }
}
