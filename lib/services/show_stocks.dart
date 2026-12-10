/// Whether the stock prices show above the news.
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

import 'package:flutter/foundation.dart';

import 'package:shared_preferences/shared_preferences.dart';

/// Whether the row of stock prices shows, off to start. A choice for this
/// device only, kept in its preferences.

class ShowStocks extends ValueNotifier<bool> {
  ShowStocks() : super(false);

  static const _key = 'newspod_show_stocks';

  /// Read the choice saved on this device.

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    value = prefs.getBool(_key) ?? false;
  }

  /// Show the prices, or not, and remember it.

  Future<void> set(bool show) async {
    value = show;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, show);
  }
}

/// The app's one choice of showing the stock prices.

final showStocks = ShowStocks();
