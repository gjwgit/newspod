/// Find places for their weather by name.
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
import 'package:newspod/services/fetch_feed.dart';

/// Finds the places for what was typed.

typedef PlaceFinder = Future<List<Place>> Function(String text);

/// The towns and cities Open-Meteo matches to the name [text], the largest
/// first. Throws a [FormatException] saying so when nothing is found.

Future<List<Place>> findPlaces(
  String text, {
  Future<String> Function(String url) read = fetchText,
}) async {
  final search = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
    'name': text.trim(),
    'count': '10',
    'language': 'en',
  });
  final json = jsonDecode(await read(search.toString())) as Map;
  final found = [
    for (final result in (json['results'] as List?) ?? const [])
      if (result is Map<String, dynamic> &&
          result['name'] is String &&
          result['latitude'] is num &&
          result['longitude'] is num)
        Place.fromGeocoding(result),
  ];

  if (found.isEmpty) {
    throw const FormatException(
      'No places were found. Try the name of a town or city alone, like '
      'Canberra.',
    );
  }

  return found;
}
