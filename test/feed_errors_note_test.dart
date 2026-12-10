/// Tests for the note that feeds could not be read.

library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:newspod/widgets/feed_errors_note.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets(
    'on a desktop or phone it counts the feeds and points to Settings',
    (tester) async {
      await tester.pumpWidget(
        _wrap(const FeedErrorsNote(count: 2, web: false)),
      );

      expect(find.text('2 feeds could not be read.'), findsOneWidget);
      expect(find.text('Settings, under Feeds, says why.'), findsOneWidget);
      expect(find.text('Install'), findsNothing);
    },
  );

  testWidgets('in a browser it says why and offers the install guide', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(const FeedErrorsNote(count: 4, web: true)));

    expect(find.text('News feeds blocked on browser.'), findsOneWidget);
    expect(find.textContaining('installing NewsPod on your'), findsOneWidget);
    expect(find.text('Install'), findsOneWidget);
  });
}
