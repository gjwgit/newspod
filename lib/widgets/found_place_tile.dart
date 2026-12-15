/// A place found, to add its weather.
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

/// [found] by its name, region and where it is, with a button to add it, or
/// a tick when it is already added.

class FoundPlaceTile extends StatelessWidget {
  const FoundPlaceTile({super.key, required this.found});

  /// The place found.

  final Place found;

  Future<void> _add(BuildContext context) async {
    await placeList.add(found);
    if (!context.mounted) return;

    showPositiveSnackBar(context, 'Added ${found.name}.');
  }

  @override
  Widget build(BuildContext context) {
    final where =
        '${found.latitude.toStringAsFixed(2)}, '
        '${found.longitude.toStringAsFixed(2)}';

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.place_outlined),
      title: Text(found.name),
      subtitle: Text(
        [found.region, where].where((s) => s.isNotEmpty).join(' · '),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: placeList.containsKey(found.key)
          ? MarkdownTooltip(
              message: """

**Added**

This place's weather already shows above the news.

""",
              child: const Icon(Icons.check),
            )
          : MarkdownTooltip(
              message: """

**Add Place**

Show this place's temperature now, today's low and high, and the sky, in
the row of weather above the news.

""",
              child: TextButton(
                onPressed: () => _add(context),
                child: const Text('Add'),
              ),
            ),
    );
  }
}
