/// One stock in the row of prices above the news.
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

import 'package:newspod/models/quote.dart';
import 'package:newspod/utils/open_link.dart';

/// A stock's symbol, latest price and change since the previous close, green
/// when up and red when down, or a dash when its price could not be read.
/// Tapped, its Yahoo Finance page opens, with its price over time and its
/// news.

class StockChip extends StatelessWidget {
  const StockChip({super.key, required this.symbol, this.quote});

  /// The stock's symbol.

  final String symbol;

  /// The stock's price, or null when it could not be read.

  final Quote? quote;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final change = quote?.change;
    final up = Theme.of(context).brightness == Brightness.dark
        ? Colors.green.shade300
        : Colors.green.shade800;

    return MarkdownTooltip(
      message:
          """

**$symbol**

Open its page on Yahoo Finance, with its price over time and its news.

""",
      child: Material(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => openLink(
            context,
            'https://finance.yahoo.com/quote/${Uri.encodeComponent(symbol)}',
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                Text(
                  symbol,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(quote?.priceText ?? '—'),
                if (change != null)
                  Text(
                    quote!.changeText,
                    style: TextStyle(color: change < 0 ? scheme.error : up),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
