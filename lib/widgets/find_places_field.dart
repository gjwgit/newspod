/// The field to find places for their weather, and the places found.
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

import 'package:newspod/models/place.dart';
import 'package:newspod/services/find_places.dart';
import 'package:newspod/services/place_list.dart';
import 'package:newspod/widgets/find_field.dart';
import 'package:newspod/widgets/found_place_tile.dart';

/// The name of a town or city, and the places found, each to add. What is
/// wrong shows under the field until it is edited.

class FindPlacesField extends StatelessWidget {
  const FindPlacesField({super.key, this.find = findPlaces});

  /// How the places are found, replaced in tests.

  final PlaceFinder find;

  @override
  Widget build(BuildContext context) {
    return FindField<Place>(
      find: find,
      label: 'Find places',
      hint: 'Canberra, Hobart, or London',
      empty: 'Enter the name of a town or city, like Canberra.',
      tooltip: """

**Find Places**

Give the name of a town or city. It is sent to Open-Meteo, which lists the
places of that name, the largest first, each with its region and country.

""",
      added: placeList,
      tileOf: (found) => FoundPlaceTile(key: ValueKey(found.key), found: found),
    );
  }
}
