/// The app's home, the solidui scaffold with its menu of pages.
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
import 'package:solidpod/solidpod.dart' show getWebId, isUserLoggedIn;
import 'package:solidui/solidui.dart';

import 'package:newspod/constants/app.dart';
import 'package:newspod/models/story_place.dart';
import 'package:newspod/screens/news_screen.dart';
import 'package:newspod/screens/settings_screen.dart';
import 'package:newspod/screens/stories_screen.dart';
import 'package:newspod/services/news.dart';
import 'package:newspod/services/place_list.dart';
import 'package:newspod/services/pod_login_record.dart';
import 'package:newspod/services/stock_list.dart';
import 'package:newspod/services/stock_quotes.dart';
import 'package:newspod/services/weather_reports.dart';

/// The scaffold: the News, Later, Viewed, Dismissed and Settings pages, a
/// Refresh button in the app bar, and the login status for the optional Pod.

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? _webId;

  @override
  void initState() {
    super.initState();
    _loadWebId();
  }

  // 20261102 gjw Once logged in the feeds, and the stories dismissed, kept
  // for later and viewed on other devices, are fetched, and changes made
  // here while logged out reach the Pod.
  //
  // 20261210 gjw The stocks too.
  //
  // 20261216 gjw And the places for the weather.

  Future<void> _loadWebId() async {
    final webId = await getWebId();
    if (webId != null) {
      news.sync();
      stockList.sync();
      placeList.sync();
      _recordLogin();
    }
    if (mounted) setState(() => _webId = webId);
  }

  // 20261223 gjw Home is built afresh after every login, so it is where a
  // login is noticed and recorded. From then on, start-up shows the login
  // page whenever the saved session cannot be restored. A stored WebID is
  // not a session, so ask for a live login before recording one.

  Future<void> _recordLogin() async {
    try {
      if (await isUserLoggedIn()) await PodLoginRecord.note();
    } on Object catch (e) {
      debugPrint('[Home] login state unknown: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SolidScaffold(
      appBar: SolidAppBarConfig(
        title: appName,
        actions: [
          SolidAppBarAction(
            icon: Icons.refresh,
            tooltip:
                '**Refresh**\n\nRead every feed again for the latest '
                'stories, and the latest stock prices and weather when shown. On '
                'a phone, '
                'pulling the news down does the same.',
            onPressed: () {
              news.refresh();
              stockQuotes.refresh();
              weatherReports.refresh();
            },
          ),
        ],

        // 20261002 gjw Always supply the versionConfig. SolidScaffold loads the
        // version only if it is present when the scaffold is first built.
        versionConfig: const SolidVersionConfig(changelogUrl: changelogUrl),
      ),
      themeToggle: const SolidThemeToggleConfig(enabled: true),
      statusBar: SolidStatusBarConfig(
        serverInfo: _webId != null ? SolidServerInfo.fromWebId(_webId!) : null,
        loginStatus: SolidLoginStatus(webId: _webId),
        securityKeyStatus: const SolidSecurityKeyStatus(
          title: 'NewsPod Security Keys',
        ),
      ),
      aboutConfig: SolidAboutConfig(
        applicationName: appTitle.replaceAll(' - ', '\n'),
        applicationIcon: Image.asset(
          'assets/images/app_icon.png',
          width: 64,
          height: 64,
        ),
        applicationLegalese: '© 2026 Togaware Pty Ltd',
        text: """
NewsPod gathers the stories from the RSS and Atom feeds you choose into one
list, newest first. Tap a story to read it in full on its own site, and it
moves to Viewed. Swipe it right to keep it for later, or left to remove it.
Find, add and remove feeds under Settings, and choose stocks whose prices
show above the news, and places whose weather shows under them.

There is no account, no tracking and no algorithm choosing what you see. Your
feeds, and the stories you keep, view and swipe away, are kept on this device.
Logging in to a Solid Pod is optional. When you do, they are kept on your Pod
too, encrypted, so every device shows the same feeds, the same stories kept
for later and viewed, and the same stories stay away.

**GitHub** [https://github.com/gjwgit/newspod](https://github.com/gjwgit/newspod)

**Author** [Graham Williams](https://togaware.com/graham.williams.html)
""",
      ),
      menu: const [
        SolidMenuItem(
          title: 'News',
          icon: Icons.newspaper,
          tooltip:
              '**News**\n\nThe stories from all your feeds, newest first. '
              'Tap one to read it on its own site, which moves it to Viewed. '
              'Swipe it right to keep it for later, or left to remove it.',
          child: NewsScreen(),
        ),
        SolidMenuItem(
          title: 'Later',
          icon: Icons.watch_later_outlined,
          tooltip:
              '**Later**\n\nThe stories swiped right in the news, kept even '
              'after their feeds drop them. Swipe one right once read to move '
              'it to Viewed, or left to remove it.',
          child: StoriesScreen(
            place: StoryPlace.later,
            empty:
                'Nothing kept for later. Swipe a story right in the News to '
                'keep it here, even after its feed drops it.',
          ),
        ),
        SolidMenuItem(
          title: 'Viewed',
          icon: Icons.history,
          tooltip:
              '**Viewed**\n\nThe stories opened from the news, or swiped right '
              'under Later, the latest first, kept even after their feeds drop '
              'them. Swipe one right to put it back in the news, or left to '
              'remove it.',
          child: StoriesScreen(
            place: StoryPlace.viewed,
            empty:
                'Nothing viewed yet. A story opened from the News, or swiped '
                'right under Later, moves here, to find again.',
          ),
        ),
        SolidMenuItem(
          title: 'Dismissed',
          icon: Icons.visibility_off_outlined,
          tooltip:
              '**Dismissed**\n\nThe stories swiped out of the news, while '
              'their feeds still have them. Swipe one right to bring it back '
              'to the news.',
          child: StoriesScreen(
            place: StoryPlace.dismissed,
            empty:
                'Nothing dismissed. Swipe a story left in the News to '
                'dismiss it, and it is listed here until its feed drops it.',
          ),
        ),
        SolidMenuItem(
          title: 'Settings',
          icon: Icons.settings_outlined,
          tooltip:
              '**Settings**\n\nThe feeds the news comes from: find a feed by '
              'a site\'s address or by words, add it, or remove one. And the '
              'stocks whose prices show in a row above the news, and the '
              'places whose weather shows under them, none to start.',
          child: SettingsScreen(),
        ),
      ],
    );
  }
}
