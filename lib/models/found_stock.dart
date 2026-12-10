/// A stock found by searching for its name or symbol.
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

/// A stock or index found by [findStocks], by its symbol, with its name and
/// the exchange it trades on.

class FoundStock {
  const FoundStock({required this.symbol, this.name = '', this.exchange = ''});

  /// Read one of the quotes in Yahoo Finance's answer to a search.

  factory FoundStock.fromJson(Map<String, dynamic> json) => FoundStock(
    symbol: json['symbol'] as String,
    name: (json['longname'] ?? json['shortname'] ?? '') as String,
    exchange: (json['exchDisp'] ?? '') as String,
  );

  /// The symbol Yahoo Finance knows it by, like CBA.AX.

  final String symbol;

  /// The company's or index's name, or empty when not known.

  final String name;

  /// The exchange it trades on, or empty when not known.

  final String exchange;
}
