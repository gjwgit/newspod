/// One place in the list of places under Settings.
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
import 'package:solidui/solidui.dart';

import 'package:newspod/models/place.dart';
import 'package:newspod/services/place_list.dart';

/// A place by its name and region, and a button to remove it, with Undo.

class PlaceTile extends StatelessWidget {
  const PlaceTile({super.key, required this.place});

  /// The place.

  final Place place;

  Future<void> _remove(BuildContext context) async {
    final at = await placeList.removeKey(place.key);
    if (!context.mounted) return;

    showPositiveSnackBar(
      context,
      'Removed ${place.name}.',
      actionLabel: 'Undo',
      onAction: () => placeList.add(place, at: at),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.place_outlined),
      title: Text(place.name),
      subtitle: place.region.isEmpty ? null : Text(place.region),
      trailing: MarkdownTooltip(
        message: """

**Remove**

Stop showing this place's weather above the news. Undo puts it back.

""",
        child: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: () => _remove(context),
        ),
      ),
    );
  }
}
