/// Tests for the weather at a place, and the place itself.

library;

import 'package:flutter_test/flutter_test.dart';

import 'package:newspod/models/place.dart';
import 'package:newspod/models/weather.dart';
import 'package:newspod/utils/weather_words.dart';

void main() {
  const weather = Weather(now: 17.8, low: 11.2, high: 33.6, code: 3);

  test('shown in °C like 17.8 (11 - 34 overcast)', () {
    expect(weather.text(fahrenheit: false), '17.8 (11 - 34 overcast)');
  });

  test('shown in °F when chosen', () {
    expect(weather.text(fahrenheit: true), '64.0 (52 - 92 overcast)');
  });

  test("read from Open-Meteo's forecast", () {
    final read = Weather.fromForecast({
      'current': {'temperature_2m': 19.1, 'weather_code': 2},
      'daily': {
        'temperature_2m_min': [16.3],
        'temperature_2m_max': [31.8],
      },
    });

    expect(read.text(fahrenheit: false), '19.1 (16 - 32 partly cloudy)');
  });

  test('a code not known says so', () {
    expect(weatherWords(0), 'clear');
    expect(weatherWords(95), 'thunderstorm');
    expect(weatherWords(42), 'unknown');
  });

  test('a place is saved and read back, known by where it is', () {
    final place = Place.fromGeocoding({
      'name': 'Canberra',
      'latitude': -35.28346,
      'longitude': 149.12807,
      'country': 'Australia',
      'admin1': 'Australian Capital Territory',
    });
    final again = Place.fromJson(place.toJson());

    expect(again.name, 'Canberra');
    expect(again.region, 'Australian Capital Territory, Australia');
    expect(again.key, '-35.28346,149.12807');
  });
}
