import 'package:material_ui/material_ui.dart';

import '../../features/property/domain/property_stage.dart';

/// Raw brand colors. Prefer [AppPalette] in widgets so light/dark resolve
/// automatically.
abstract final class BrandColors {
  // Dark
  static const darkBackground = Color(0xFF0B0F14);
  static const darkSurface = Color(0xFF121821);
  static const darkElevated = Color(0xFF1A2230);
  static const darkBorder = Color(0xFF243042);
  static const darkTextPrimary = Color(0xFFE6EDF3);
  static const darkTextSecondary = Color(0xFF8B98A5);
  static const emerald = Color(0xFF3DDC97);

  // Light
  static const lightBackground = Color(0xFFF5F7FA);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightElevated = Color(0xFFFFFFFF);
  static const lightBorder = Color(0xFFE2E8EF);
  static const lightTextPrimary = Color(0xFF0B0F14);
  static const lightTextSecondary = Color(0xFF56626F);
  // Darker emerald so accent text keeps 4.5:1 on white.
  static const emeraldDeep = Color(0xFF0A7F52);

  // Stage colors (pins always use these exact values).
  static const preForeclosure = Color(0xFFF5B941);
  static const auction = Color(0xFFFF6B6B);
  static const bankOwned = Color(0xFF4DA3FF);
  static const soldRemoved = Color(0xFF6B7785);

  // Text-safe stage variants for light surfaces.
  static const preForeclosureDeep = Color(0xFF8A5A00);
  static const auctionDeep = Color(0xFFB83232);
  static const bankOwnedDeep = Color(0xFF1B62BF);
  static const soldRemovedDeep = Color(0xFF4F5A66);

  static const danger = Color(0xFFFF6B6B);
}

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.elevated,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
    required this.danger,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.shadow,
    required this.isDark,
  });

  final Color background;
  final Color surface;
  final Color elevated;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color accent;
  final Color onAccent;
  final Color accentSoft;
  final Color danger;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final List<BoxShadow> shadow;
  final bool isDark;

  static const dark = AppPalette(
    background: BrandColors.darkBackground,
    surface: BrandColors.darkSurface,
    elevated: BrandColors.darkElevated,
    border: BrandColors.darkBorder,
    textPrimary: BrandColors.darkTextPrimary,
    textSecondary: BrandColors.darkTextSecondary,
    accent: BrandColors.emerald,
    onAccent: BrandColors.darkBackground,
    accentSoft: Color(0x293DDC97),
    danger: BrandColors.danger,
    shimmerBase: Color(0xFF161D28),
    shimmerHighlight: Color(0xFF222C3B),
    shadow: [],
    isDark: true,
  );

  static const light = AppPalette(
    background: BrandColors.lightBackground,
    surface: BrandColors.lightSurface,
    elevated: BrandColors.lightElevated,
    border: BrandColors.lightBorder,
    textPrimary: BrandColors.lightTextPrimary,
    textSecondary: BrandColors.lightTextSecondary,
    accent: BrandColors.emeraldDeep,
    onAccent: Color(0xFFFFFFFF),
    accentSoft: Color(0x1F0A7F52),
    danger: BrandColors.auctionDeep,
    shimmerBase: Color(0xFFE9EDF2),
    shimmerHighlight: Color(0xFFF6F8FA),
    shadow: [
      BoxShadow(
        color: Color(0x140B0F14),
        blurRadius: 24,
        offset: Offset(0, 8),
      ),
      BoxShadow(
        color: Color(0x0A0B0F14),
        blurRadius: 4,
        offset: Offset(0, 1),
      ),
    ],
    isDark: false,
  );

  /// Pin / marker color. Identical in both themes so the map legend is stable.
  Color stagePin(PropertyStage stage) => switch (stage) {
    PropertyStage.preForeclosure => BrandColors.preForeclosure,
    PropertyStage.auction => BrandColors.auction,
    PropertyStage.bankOwned => BrandColors.bankOwned,
    PropertyStage.soldRemoved => BrandColors.soldRemoved,
  };

  /// Foreground (text/icon) color for a stage, contrast-safe on [surface].
  Color stageForeground(PropertyStage stage) {
    if (isDark) return stagePin(stage);
    return switch (stage) {
      PropertyStage.preForeclosure => BrandColors.preForeclosureDeep,
      PropertyStage.auction => BrandColors.auctionDeep,
      PropertyStage.bankOwned => BrandColors.bankOwnedDeep,
      PropertyStage.soldRemoved => BrandColors.soldRemovedDeep,
    };
  }

  /// Tinted background for badges and chips.
  Color stageBackground(PropertyStage stage) =>
      stagePin(stage).withValues(alpha: isDark ? 0.16 : 0.14);

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? elevated,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? accent,
    Color? onAccent,
    Color? accentSoft,
    Color? danger,
    Color? shimmerBase,
    Color? shimmerHighlight,
    List<BoxShadow>? shadow,
    bool? isDark,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      elevated: elevated ?? this.elevated,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      accentSoft: accentSoft ?? this.accentSoft,
      danger: danger ?? this.danger,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      shadow: shadow ?? this.shadow,
      isDark: isDark ?? this.isDark,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      elevated: Color.lerp(elevated, other.elevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t)!,
      shimmerHighlight: Color.lerp(shimmerHighlight, other.shimmerHighlight, t)!,
      shadow: t < 0.5 ? shadow : other.shadow,
      isDark: t < 0.5 ? isDark : other.isDark,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.dark;
}
