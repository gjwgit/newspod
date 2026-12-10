/// The latest price of a stock or index.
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

import 'package:intl/intl.dart';

/// A price, as the latest trade, and the change since the previous close.

class Quote {
  const Quote({required this.price, this.previous});

  /// Read the answer from Yahoo Finance's chart of one day.

  factory Quote.fromChart(Map<String, dynamic> json) {
    final meta = json['chart']['result'][0]['meta'] as Map<String, dynamic>;

    return Quote(
      price: (meta['regularMarketPrice'] as num).toDouble(),
      previous: (meta['chartPreviousClose'] as num?)?.toDouble(),
    );
  }

  /// The latest price.

  final double price;

  /// The price at the previous close, when known.

  final double? previous;

  /// The price to show, with thousands separated.

  String get priceText => NumberFormat('#,##0.00').format(price);

  /// The change since the previous close as a percentage, when known.

  double? get change => switch (previous) {
    final p? when p != 0 => (price - p) / p * 100,
    _ => null,
  };

  /// The change to show, signed, like +1.25%, or empty when not known.

  String get changeText => switch (change) {
    final c? => '${c >= 0 ? '+' : ''}${c.toStringAsFixed(2)}%',
    null => '',
  };
}
