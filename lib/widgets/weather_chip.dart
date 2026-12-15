/// One place in the row of weather above the news.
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

import 'package:newspod/models/place.dart';
import 'package:newspod/models/weather.dart';
import 'package:newspod/utils/open_link.dart';

/// A place's name and its weather, like Canberra 17.8 (11 - 34 overcast), or
/// a dash when its weather could not be read. Tapped, its forecast on Yr
/// opens.

class WeatherChip extends StatelessWidget {
  const WeatherChip({
    super.key,
    required this.place,
    this.weather,
    required this.fahrenheit,
  });

  /// The place.

  final Place place;

  /// Its weather, or null when it could not be read.

  final Weather? weather;

  /// Whether the temperatures are in °F rather than °C.

  final bool fahrenheit;

  @override
  Widget build(BuildContext context) {
    final where = place.region.isEmpty ? '' : '${place.region}.\n\n';

    return MarkdownTooltip(
      message:
          """

**${place.name}**

${where}The temperature now in °${fahrenheit ? 'F' : 'C'}, then today's low
and high and the sky now, from Open-Meteo. Tap for its forecast on Yr.

""",
      child: Material(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),

          // 20261216 gjw Yr, from the Norwegian Meteorological Institute,
          // forecasts anywhere by latitude and longitude, without ads.
          onTap: () => openLink(
            context,
            Uri.https(
              'www.yr.no',
              '/en/forecast/daily-table/${place.latitude},${place.longitude}',
            ).toString(),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                Text(
                  place.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(weather?.text(fahrenheit: fahrenheit) ?? '—'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
