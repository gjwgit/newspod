/// Tests for reading the weather at the places.

library;

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:newspod/models/place.dart';
import 'package:newspod/models/weather.dart';
import 'package:newspod/services/device_switch.dart';
import 'package:newspod/services/place_list.dart';
import 'package:newspod/services/weather_reports.dart';

const _canberra = Place(name: 'Canberra', latitude: -35.3, longitude: 149.1);
const _nowhere = Place(name: 'Nowhere', latitude: 0, longitude: 0);

void main() {
  late PlaceList list;
  late DeviceSwitch show;
  late List<String> asked;

  // The weather as the fake fetcher answers it, by place.

  Future<Weather> fetch(Place place) async {
    asked.add(place.name);
    if (place.name == 'Nowhere') throw const FormatException('No weather.');

    return const Weather(now: 17.8, low: 11, high: 34, code: 3);
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    list = PlaceList(connected: () async => false);
    show = DeviceSwitch('newspod_show_weather');
    asked = [];
    await list.add(_canberra);
    await list.add(_nowhere);
  });

  test('nothing is fetched while the weather is not shown', () async {
    final reports = WeatherReports(list, show, fetch);
    await reports.refresh();

    expect(asked, isEmpty);
    expect(reports.reports, isEmpty);
  });

  test('when shown each is read, and one that fails is missing', () async {
    final reports = WeatherReports(list, show, fetch);
    await show.set(true);
    await reports.refresh();

    expect(asked, containsAll(['Canberra', 'Nowhere']));
    expect(reports.reports.keys, [_canberra.key]);
  });

  test('the places are saved and read back, none to start', () async {
    final again = PlaceList(connected: () async => false);
    await again.load();
    expect(again.places.map((p) => p.name), ['Canberra', 'Nowhere']);

    SharedPreferences.setMockInitialValues({});
    final fresh = PlaceList(connected: () async => false);
    await fresh.load();
    expect(fresh.places, isEmpty);
  });
}
