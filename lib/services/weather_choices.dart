/// Whether the weather shows above the news, and in which units.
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

import 'package:newspod/services/device_switch.dart';

/// Whether the row of weather shows, off to start. A choice for this device
/// only.

final showWeather = DeviceSwitch('newspod_show_weather');

/// Whether the temperatures are in °F rather than °C, °C to start. A choice
/// for this device only.

final fahrenheit = DeviceSwitch('newspod_fahrenheit');
