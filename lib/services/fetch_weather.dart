/// Fetch the weather at a place from the web.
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

import 'dart:convert';

import 'package:newspod/models/place.dart';
import 'package:newspod/models/weather.dart';
import 'package:newspod/services/fetch_feed.dart';

/// Reads the weather at a place.

typedef WeatherFetcher = Future<Weather> Function(Place place);

/// Fetch the weather now at [place], and today's low and high, from
/// Open-Meteo, which needs no key, in °C.

Future<Weather> fetchWeather(Place place) async {
  // 20261216 gjw The address is built by hand since Uri's queryParameters
  // would encode the commas between the names of the values asked for.

  final url =
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=${place.latitude}&longitude=${place.longitude}'
      '&current=temperature_2m,weather_code'
      '&daily=temperature_2m_min,temperature_2m_max'
      '&timezone=auto&forecast_days=1';

  return Weather.fromForecast(jsonDecode(await fetchText(url)));
}
