import 'dart:async';

import 'package:flutter/services.dart';

/// Fire-and-forget haptics.
abstract final class Haptics {
  static void selection() => unawaited(HapticFeedback.selectionClick());

  static void light() => unawaited(HapticFeedback.lightImpact());

  /// Saving to the watchlist.
  static void success() => unawaited(HapticFeedback.mediumImpact());

  /// Drive Mode: a property came into range. Gentle double tap.
  static Future<void> proximityAlert() async {
    await HapticFeedback.mediumImpact();
    await Future<void>.delayed(const Duration(milliseconds: 120));
    await HapticFeedback.lightImpact();
  }
}
