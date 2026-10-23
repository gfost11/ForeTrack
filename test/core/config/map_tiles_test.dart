import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/config/map_tiles.dart';

void main() {
  test('falls back to OpenStreetMap without a key', () {
    final tiles = MapTiles.forTheme(dark: true, apiKey: '');
    expect(tiles.urlTemplate, startsWith('https://tile.openstreetmap.org/'));
    expect(tiles.isDarkStyle, isFalse);
    expect(tiles.attribution, contains('OpenStreetMap'));
  });

  test('uses MapTiler light and dark styles with a key', () {
    final light = MapTiles.forTheme(dark: false, apiKey: 'abc');
    final dark = MapTiles.forTheme(dark: true, apiKey: 'abc');
    expect(light.urlTemplate, contains('/maps/streets-v2/'));
    expect(light.urlTemplate, endsWith('?key=abc'));
    expect(dark.urlTemplate, contains('/maps/streets-v2-dark/'));
    expect(dark.isDarkStyle, isTrue);
    expect(light.attribution, contains('MapTiler'));
  });
}
