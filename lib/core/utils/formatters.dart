import 'package:intl/intl.dart';

enum DistanceUnit {
  miles('mi', 'Miles'),
  kilometers('km', 'Kilometers');

  const DistanceUnit(this.suffix, this.label);

  final String suffix;
  final String label;
}

abstract final class Formatters {
  static final _full = NumberFormat.currency(
    locale: 'en_US',
    symbol: r'$',
    decimalDigits: 0,
  );
  static final _date = DateFormat('MMM d, y');
  static final _shortDate = DateFormat('MMM d');
  static final _number = NumberFormat.decimalPattern('en_US');

  /// `$245,000`
  static String moneyFull(num? value) =>
      value == null ? '—' : _full.format(value);

  /// `$245K`, `$1.2M`, `$950`
  static String moneyCompact(num? value) {
    if (value == null) return '—';
    final negative = value < 0;
    final v = value.abs();
    String body;
    if (v >= 1000000) {
      final m = v / 1000000;
      body = '${_trim(m, m >= 10 ? 1 : 2)}M';
    } else if (v >= 1000) {
      final k = v / 1000;
      body = '${_trim(k, k >= 100 ? 0 : 1)}K';
    } else {
      body = v.round().toString();
    }
    return '${negative ? '-' : ''}\$$body';
  }

  static String _trim(double v, int digits) {
    var s = v.toStringAsFixed(digits);
    if (s.contains('.')) {
      s = s.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
    }
    return s;
  }

  /// `1,850`
  static String number(num? value) =>
      value == null ? '—' : _number.format(value);

  /// `32%`
  static String percent(double? value, {int digits = 0}) =>
      value == null ? '—' : '${value.toStringAsFixed(digits)}%';

  static String date(DateTime? d) => d == null ? '—' : _date.format(d);

  static String shortDate(DateTime? d) =>
      d == null ? '—' : _shortDate.format(d);

  /// Relative day distance: `today`, `tomorrow`, `in 6 days`, `3 days ago`.
  static String relativeDays(DateTime target, {DateTime? now}) {
    final days = daysUntil(target, now: now);
    if (days == 0) return 'today';
    if (days == 1) return 'tomorrow';
    if (days == -1) return 'yesterday';
    if (days > 0) {
      if (days < 60) return 'in $days days';
      return 'in ${(days / 30).round()} months';
    }
    final ago = -days;
    if (ago < 60) return '$ago days ago';
    return '${(ago / 30).round()} months ago';
  }

  /// Whole calendar days between [now] and [target] (negative = past).
  static int daysUntil(DateTime target, {DateTime? now}) {
    final n = now ?? DateTime.now();
    final a = DateTime(n.year, n.month, n.day);
    final b = DateTime(target.year, target.month, target.day);
    return b.difference(a).inDays;
  }

  /// `Updated 2h ago`
  static String updatedAgo(DateTime updated, {DateTime? now}) =>
      'Updated ${timeAgo(updated, now: now)}';

  static String timeAgo(DateTime t, {DateTime? now}) {
    final diff = (now ?? DateTime.now()).difference(t);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 30) return '${diff.inDays}d ago';
    return 'on ${date(t)}';
  }

  /// Formats a distance given in miles in the user's unit: `0.4 mi`, `12 km`.
  static String distance(double miles, DistanceUnit unit) {
    final v = unit == DistanceUnit.miles ? miles : miles * 1.609344;
    if (v < 0.1) {
      return unit == DistanceUnit.miles
          ? '${(miles * 5280).round()} ft'
          : '${(v * 1000).round()} m';
    }
    final digits = v < 10 ? 1 : 0;
    return '${v.toStringAsFixed(digits)} ${unit.suffix}';
  }

  /// Radius label for sliders: `0.5 mi`, `25 mi`.
  static String radius(double miles, DistanceUnit unit) {
    final v = unit == DistanceUnit.miles ? miles : miles * 1.609344;
    return '${_trim(v, v < 10 ? 1 : 0)} ${unit.suffix}';
  }
}
