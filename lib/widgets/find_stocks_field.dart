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

import 'package:markdown_tooltip/markdown_tooltip.dart';
import 'package:material_ui/material_ui.dart';

import 'package:newspod/models/found_stock.dart';
import 'package:newspod/services/fetch_feed.dart';
import 'package:newspod/services/find_stocks.dart';
import 'package:newspod/services/stock_list.dart';
import 'package:newspod/widgets/found_stock_tile.dart';

/// A company's name or a stock's symbol, and the stocks found, each to add.
/// What is wrong shows under the field until it is edited.

class FindStocksField extends StatefulWidget {
  const FindStocksField({super.key, this.find = findStocks});

  /// How the stocks are found, replaced in tests.

  final StockFinder find;

  @override
  State<FindStocksField> createState() => _FindStocksFieldState();
}

class _FindStocksFieldState extends State<FindStocksField> {
  final _controller = TextEditingController();
  List<FoundStock> _found = const [];
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _find() async {
    final text = _controller.text.trim();

    if (text.isEmpty) {
      return setState(
        () => _error = 'Enter a company name, or a symbol like BHP.AX.',
      );
    }

    setState(() => _busy = true);

    try {
      _found = await widget.find(text);
    } catch (e) {
      _found = const [];
      _error = feedError(e);
    }

    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                enabled: !_busy,
                decoration: InputDecoration(
                  labelText: 'Find stocks',
                  hintText: 'Commonwealth Bank, BHP.AX, or ASX 200',
                  errorText: _error,
                  errorMaxLines: 3,
                ),
                onChanged: (_) => setState(() => _error = null),
                onSubmitted: (_) => _find(),
              ),
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: MarkdownTooltip(
                message: """

**Find Stocks**

Give a company's name, an index like ASX 200, or a symbol. It is sent to
Yahoo Finance, which lists the stocks and indexes that match, each on the
exchanges it trades on.

""",
                child: FilledButton(
                  onPressed: _busy ? null : _find,
                  child: _busy
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Find'),
                ),
              ),
            ),
          ],
        ),

        // 20261210 gjw The tiles show which stocks are already added, so
        // they follow the stock list, as Undo on a removed stock changes it.
        ListenableBuilder(
          listenable: stockList,
          builder: (context, _) => Column(
            children: [
              for (final found in _found)
                FoundStockTile(key: ValueKey(found.symbol), found: found),
              if (_found.isNotEmpty) const Divider(),
            ],
          ),
        ),
      ],
    );
  }
}
