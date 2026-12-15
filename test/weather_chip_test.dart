/// Tests for one place in the row of weather.

library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:newspod/models/place.dart';
import 'package:newspod/models/weather.dart';
import 'package:newspod/widgets/weather_chip.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

const _canberra = Place(name: 'Canberra', latitude: -35.3, longitude: 149.1);

void main() {
  testWidgets('the place and its weather show', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const WeatherChip(
          place: _canberra,
          weather: Weather(now: 17.8, low: 11, high: 34, code: 3),
          fahrenheit: false,
        ),
      ),
    );

    expect(find.text('Canberra'), findsOneWidget);
    expect(find.text('17.8 (11 - 34 overcast)'), findsOneWidget);
  });

  testWidgets('weather not read shows a dash', (tester) async {
    await tester.pumpWidget(
      _wrap(const WeatherChip(place: _canberra, fahrenheit: true)),
    );

    expect(find.text('Canberra'), findsOneWidget);
    expect(find.text('—'), findsOneWidget);
  });

  testWidgets('it can be tapped, to open its forecast', (tester) async {
    await tester.pumpWidget(
      _wrap(const WeatherChip(place: _canberra, fahrenheit: false)),
    );

    expect(find.byType(InkWell), findsOneWidget);
  });
}
