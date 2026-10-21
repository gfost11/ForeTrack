/// Base class for errors that carry a user-presentable message.
class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Thrown by data sources when the network is unreachable.
class OfflineException extends AppException {
  const OfflineException() : super('No internet connection.');
}

class LocationException extends AppException {
  const LocationException(super.message, {this.permanentlyDenied = false});

  /// True when the user must enable location in system settings.
  final bool permanentlyDenied;
}
