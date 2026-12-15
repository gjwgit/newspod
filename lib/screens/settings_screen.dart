/// The settings: the feeds, the stocks, and the weather.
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

import 'package:material_ui/material_ui.dart';

import 'package:newspod/screens/feeds_screen.dart';
import 'package:newspod/screens/stocks_screen.dart';
import 'package:newspod/screens/weather_screen.dart';

/// The feeds the news comes from, the stocks whose prices show above it,
/// and the places whose weather shows under them, each under its own tab.

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            tabs: [
              Tab(icon: Icon(Icons.rss_feed), text: 'Feeds'),
              Tab(icon: Icon(Icons.show_chart), text: 'Stocks'),
              Tab(icon: Icon(Icons.wb_sunny_outlined), text: 'Weather'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [FeedsScreen(), StocksScreen(), WeatherScreen()],
            ),
          ),
        ],
      ),
    );
  }
}
