/// The words for the sky, from its WMO weather code.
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

/// The sky in a word or two, like overcast, for the WMO weather [code] that
/// Open-Meteo gives.

String weatherWords(int code) => switch (code) {
  0 => 'clear',
  1 => 'mostly clear',
  2 => 'partly cloudy',
  3 => 'overcast',
  45 || 48 => 'fog',
  51 || 53 || 55 => 'drizzle',
  56 || 57 => 'freezing drizzle',
  61 => 'light rain',
  63 => 'rain',
  65 => 'heavy rain',
  66 || 67 => 'freezing rain',
  71 => 'light snow',
  73 => 'snow',
  75 => 'heavy snow',
  77 => 'snow grains',
  80 || 81 => 'showers',
  82 => 'heavy showers',
  85 || 86 => 'snow showers',
  95 => 'thunderstorm',
  96 || 99 => 'thunderstorm with hail',
  _ => 'unknown',
};
