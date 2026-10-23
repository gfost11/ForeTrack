import 'dart:io';

import '../server/foretrack_server.dart';

Future<void> main() async {
  final port = int.tryParse(Platform.environment['PORT'] ?? '8080');
  if (port == null || port < 0 || port > 65535) {
    stderr.writeln('PORT must be between 0 and 65535');
    exitCode = 64;
    return;
  }
  final server = ForeTrackServer(
    loadJson: () => File('assets/data/properties.json').readAsString(),
  );
  final listener = await server.listen(port: port);
  stdout.writeln(
    'ForeTrack sample API listening on http://127.0.0.1:${listener.port}',
  );
  stdout.writeln('Data: synthetic sample listings');
}
