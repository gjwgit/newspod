/// Main program for NewsPod, a privacy-first news feed reader.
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
import 'package:solidui/solidui.dart';
import 'package:window_manager/window_manager.dart';

import 'package:newspod/app.dart';
import 'package:newspod/constants/app.dart';
import 'package:newspod/services/feed_list.dart';
import 'package:newspod/services/news.dart';
import 'package:newspod/services/place_list.dart';
import 'package:newspod/services/pod_login_record.dart';
import 'package:newspod/services/show_stocks.dart';
import 'package:newspod/services/stock_list.dart';
import 'package:newspod/services/stock_quotes.dart';
import 'package:newspod/services/weather_choices.dart';
import 'package:newspod/services/weather_reports.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SolidSecurityKeyCentralManager.instance;

  // 20261102 gjw Read the saved feeds, and the stories dismissed, kept for
  // later and viewed, before the first frame, then start reading the news while
  // the window opens.

  await feedList.load();
  await news.load();
  news.refresh();

  // 20261210 gjw Likewise the stocks, and whether their prices show above the
  // news, which is off until turned on under Settings.

  await stockList.load();
  await showStocks.load();
  stockQuotes.refresh();

  // 20261216 gjw And the places, whether their weather shows under the
  // stocks, off until turned on under Settings, and in °C or °F.

  await placeList.load();
  await showWeather.load();
  await fahrenheit.load();
  weatherReports.refresh();

  // 20260913 gjw Open at the size the window was last left at, and keep that
  // size up to date as it is resized. The user sets the size, and turns off
  // remembering it, under Settings in the profile menu. Until a size has been
  // remembered the window opens at the default in `linux/my_application.cc`.

  if (isDesktop) {
    await windowManager.ensureInitialized();
    await SolidWindowSize.show(const WindowOptions(title: appTitle));
  }

  // 20261223 gjw Skip the login page only on a device that has never been
  // logged in to a Pod from NewsPod. See PodLoginRecord.

  final skipLogin = !await PodLoginRecord.seen();

  runApp(App(skipLogin: skipLogin));
}
