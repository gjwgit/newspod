/// Constants for the app as a whole.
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

/// Application name displayed in the UI.

const appName = 'NewsPod';

/// Application title displayed as the window title.

const String appTitle = 'NewsPod - Privacy-First News Feeds';

/// App directory name used by solidpod for storage paths.

const appDirectory = 'newspod';

/// The seed for the app's colour scheme, a newsprint brick red.

const seedColour = Color(0xFFB23A2E);

/// The install guide, offered in a browser, where the feeds cannot be read.

const installGuideUrl = 'https://gjwgit.github.io/newspod/INSTALL.html';

/// The CHANGELOG, linked from the version shown in the app bar.

const changelogUrl = 'https://github.com/gjwgit/newspod/blob/dev/CHANGELOG.md';
