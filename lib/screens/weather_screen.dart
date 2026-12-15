/// The places whose weather shows above the news.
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

import 'package:newspod/services/place_list.dart';
import 'package:newspod/services/weather_choices.dart';
import 'package:newspod/widgets/find_places_field.dart';
import 'package:newspod/widgets/place_tile.dart';

/// A switch to show the row of weather above the news, the choice of °C or
/// °F, a field to find places to add, and the places chosen, none to start.

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([showWeather, fahrenheit, placeList]),
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Show the weather above the news'),
            subtitle: const Text(
              'The temperature now at each place below, then today\'s low and '
              'high and the sky, read from Open-Meteo on each refresh.',
            ),
            value: showWeather.value,
            onChanged: showWeather.set,
          ),
          ListTile(
            title: const Text('Temperatures in'),
            trailing: MarkdownTooltip(
              message: """

**Units**

Show the temperatures in degrees Celsius or Fahrenheit, on this device.

""",
              child: SegmentedButton<bool>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: false, label: Text('°C')),
                  ButtonSegment(value: true, label: Text('°F')),
                ],
                selected: {fahrenheit.value},
                onSelectionChanged: (chosen) => fahrenheit.set(chosen.first),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const FindPlacesField(),
          const SizedBox(height: 16),
          if (placeList.places.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'No places yet. Find one above to add its weather.',
                textAlign: TextAlign.center,
              ),
            ),
          for (final place in placeList.places) PlaceTile(place: place),
        ],
      ),
    );
  }
}
