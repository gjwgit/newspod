/// The latest weather at the places.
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

import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:newspod/models/place.dart';
import 'package:newspod/models/weather.dart';
import 'package:newspod/services/device_switch.dart';
import 'package:newspod/services/fetch_weather.dart';
import 'package:newspod/services/place_list.dart';
import 'package:newspod/services/weather_choices.dart';

/// The latest weather at each place, read again on [refresh] and whenever
/// the places change or the weather is turned on. Nothing is fetched while
/// the weather is not shown.

class WeatherReports extends ChangeNotifier {
  WeatherReports(this._list, this._show, [this._fetch = fetchWeather]) {
    _list.addListener(refresh);
    _show.addListener(refresh);
  }

  final PlaceList _list;
  final DeviceSwitch _show;
  final WeatherFetcher _fetch;

  /// The weather read, by the place's key. A place whose weather could not
  /// be read is missing.

  Map<String, Weather> reports = const {};

  /// Bring the places up to date with the Pod and, when shown, read their
  /// weather.

  Future<void> refresh() async {
    unawaited(_list.sync());
    if (!_show.value) return;

    final places = _list.places;
    final read = await Future.wait(places.map(_read));

    reports = {for (final (i, place) in places.indexed) place.key: ?read[i]};
    notifyListeners();
  }

  Future<Weather?> _read(Place place) async {
    try {
      return await _fetch(place);
    } catch (e) {
      debugPrint('[WeatherReports] ${place.name} not read: $e');
      return null;
    }
  }
}

/// The app's one set of weather reports.

final weatherReports = WeatherReports(placeList, showWeather);
