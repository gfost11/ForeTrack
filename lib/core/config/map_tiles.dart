/// Map tile source for the Scan map.
///
/// Release builds use MapTiler. Pass the key at build time, never commit it:
/// `flutter run --dart-define=MAPTILER_KEY=...`. Without a key the app falls
/// back to the public OpenStreetMap servers, which is fine for development
/// but not allowed for app traffic at scale.
class MapTiles {
  const MapTiles._({
    required this.urlTemplate,
    required this.isDarkStyle,
    required this.attribution,
    required this.attributionUrl,
    required this.maxNativeZoom,
  });

  factory MapTiles.forTheme({
    required bool dark,
    String apiKey = _mapTilerKey,
  }) {
    if (apiKey.isEmpty) {
      return const MapTiles._(
        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
        isDarkStyle: false,
        attribution: '© OpenStreetMap contributors',
        attributionUrl: 'https://www.openstreetmap.org/copyright',
        maxNativeZoom: 19,
      );
    }
    final style = dark ? 'streets-v2-dark' : 'streets-v2';
    return MapTiles._(
      // {r} becomes "@2x" on high-density screens.
      urlTemplate:
          'https://api.maptiler.com/maps/$style/256/{z}/{x}/{y}{r}.png'
          '?key=$apiKey',
      isDarkStyle: dark,
      attribution: '© MapTiler © OpenStreetMap contributors',
      attributionUrl: 'https://www.maptiler.com/copyright/',
      maxNativeZoom: 20,
    );
  }

  static const _mapTilerKey = String.fromEnvironment('MAPTILER_KEY');

  /// Package name sent in the tile request User-Agent.
  static const userAgentPackageName = 'com.gfost11.foretrack';

  final String urlTemplate;

  /// Whether the tiles are already dark. If not, dark mode inverts them.
  final bool isDarkStyle;

  final String attribution;
  final String attributionUrl;
  final int maxNativeZoom;
}
