/// The weather at a place: now, and today's low and high.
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

import 'package:newspod/utils/weather_words.dart';

/// The temperature now, today's low and high, all in °C, and the sky now as
/// its WMO weather code.

class Weather {
  const Weather({
    required this.now,
    required this.low,
    required this.high,
    required this.code,
  });

  /// Read Open-Meteo's forecast of the current weather and of today.

  factory Weather.fromForecast(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final daily = json['daily'] as Map<String, dynamic>;

    double first(String name) =>
        ((daily[name] as List).first as num).toDouble();

    return Weather(
      now: (current['temperature_2m'] as num).toDouble(),
      low: first('temperature_2m_min'),
      high: first('temperature_2m_max'),
      code: (current['weather_code'] as num).toInt(),
    );
  }

  /// The temperature now.

  final double now;

  /// Today's lowest temperature.

  final double low;

  /// Today's highest temperature.

  final double high;

  /// The sky now, as a WMO weather code.

  final int code;

  /// The weather to show, like 17.8 (11 - 34 overcast), in °F when
  /// [fahrenheit] and otherwise °C.

  String text({required bool fahrenheit}) {
    double t(double c) => fahrenheit ? c * 9 / 5 + 32 : c;

    return '${t(now).toStringAsFixed(1)} '
        '(${t(low).round()} - ${t(high).round()} ${weatherWords(code)})';
  }
}
