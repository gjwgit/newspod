/// Tests for finding places for their weather by name.

library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:newspod/services/find_places.dart';

void main() {
  test('the matches are read, with region and where they are', () async {
    late String asked;
    final found = await findPlaces(
      'perth',
      read: (url) async {
        asked = url;
        return jsonEncode({
          'results': [
            {
              'name': 'Perth',
              'latitude': -31.95224,
              'longitude': 115.8614,
              'admin1': 'Western Australia',
              'country': 'Australia',
            },
            {'name': 'Perth', 'latitude': 56.39, 'longitude': -3.44},
            {'name': 'Nowhere'},
          ],
        });
      },
    );

    expect(asked, contains('name=perth'));
    expect(found.length, 2);
    expect(found.first.region, 'Western Australia, Australia');
    expect(found.last.region, '');
    expect(found.first.key, isNot(found.last.key));
  });

  test('nothing found says so', () async {
    expect(
      () => findPlaces('zzzz', read: (_) async => jsonEncode({})),
      throwsA(isA<FormatException>()),
    );
  });
}
