/// A place whose weather shows above the news.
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

/// A town or city, by its name, the region and country it is in, and where
/// it is, for its weather.

class Place {
  const Place({
    required this.name,
    this.region = '',
    required this.latitude,
    required this.longitude,
  });

  /// Read one of the results of Open-Meteo's search for places by name.

  factory Place.fromGeocoding(Map<String, dynamic> json) => Place(
    name: json['name'] as String,
    region: [
      json['admin1'],
      json['country'],
    ].whereType<String>().where((s) => s.isNotEmpty).join(', '),
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
  );

  /// Read a place as saved by [toJson].

  factory Place.fromJson(Map<String, dynamic> json) => Place(
    name: json['name'] as String,
    region: (json['region'] ?? '') as String,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
  );

  /// The place's name, like Canberra.

  final String name;

  /// The region and country it is in, or empty when not known.

  final String region;

  /// Where it is.

  final double latitude;
  final double longitude;

  /// The place, to save.

  Map<String, Object> toJson() => {
    'name': name,
    'region': region,
    'latitude': latitude,
    'longitude': longitude,
  };

  // 20261216 gjw Known by where it is, not its name, since names repeat:
  // there is a Perth in Scotland as well as Western Australia.

  /// The key the place is known by in the list of places.

  String get key => '$latitude,$longitude';
}
