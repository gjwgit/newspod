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

import 'package:newspod/services/synced_list.dart';

/// The stock symbols, kept on this device and, when logged in, in
/// stocks.ttl on the Pod, so every device shows the same. None to start.

class StockList extends SyncedList<String> {
  StockList({super.connected, super.read, super.write})
    : super(
        key: 'newspod_stocks',
        file: 'stocks.ttl',
        keyOf: (symbol) => symbol,
        toJson: (symbol) => symbol,
        fromJson: (json) => json as String,
      );

  /// The symbols, in the order they were added.

  List<String> get symbols => items;
}

/// The app's one list of stocks.

final stockList = StockList();
