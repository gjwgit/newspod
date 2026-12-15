/// A field to find feeds, by address or by words, and add them.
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

import 'package:newspod/models/found_feed.dart';
import 'package:newspod/services/feed_list.dart';
import 'package:newspod/services/fetch_feed.dart';
import 'package:newspod/services/find_feeds.dart';
import 'package:newspod/services/news.dart';
import 'package:newspod/widgets/find_field.dart';
import 'package:newspod/widgets/found_feed_tile.dart';

/// The address of a feed or a site, or words to search for, and the feeds
/// found, each to add. What is wrong shows under the field until it is
/// edited.

class FindFeedsField extends StatelessWidget {
  const FindFeedsField({
    super.key,
    this.find = findFeeds,
    this.fetch = fetchFeed,
  });

  /// How the feeds are found, replaced in tests.

  final FeedFinder find;

  /// How a feed is read before it is added, replaced in tests.

  final FeedFetcher fetch;

  @override
  Widget build(BuildContext context) {
    return FindField<FoundFeed>(
      find: find,
      label: 'Find feeds',
      hint: 'abc.net.au, or words like canberra',
      empty: 'Enter a feed or site address, or words to search for.',
      tooltip: """

**Find Feeds**

Give the address of a feed, or of a site to list the feeds it offers. Or give
words to search for: they are sent to Feedly, which suggests the feeds most
followed there.

""",
      added: feedList,
      tileOf: (found) =>
          FoundFeedTile(key: ValueKey(found.url), found: found, fetch: fetch),
    );
  }
}
