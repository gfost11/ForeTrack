import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoPageTransitionsBuilder;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';
import 'tokens.dart';

abstract final class AppTheme {
  static const fontFamily = 'Inter';

  /// Applied to every text style so prices and counts never jitter.
  static const _tabular = [FontFeature.tabularFigures()];

  static ThemeData get dark => _build(AppPalette.dark, Brightness.dark);
  static ThemeData get light => _build(AppPalette.light, Brightness.light);

  static ThemeData _build(AppPalette p, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.accent,
      onPrimary: p.onAccent,
      primaryContainer: p.accentSoft,
      onPrimaryContainer: p.accent,
      secondary: p.textSecondary,
      onSecondary: p.background,
      error: p.danger,
      onError: p.onAccent,
      surface: p.surface,
      onSurface: p.textPrimary,
      onSurfaceVariant: p.textSecondary,
      surfaceContainerLowest: p.background,
      surfaceContainerLow: p.surface,
      surfaceContainer: p.surface,
      surfaceContainerHigh: p.elevated,
      surfaceContainerHighest: p.elevated,
      outline: p.border,
      outlineVariant: p.border,
      shadow: const Color(0xFF000000),
    );

    final textTheme = _textTheme(p);
    final isDark = brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      textTheme: textTheme,
      scaffoldBackgroundColor: p.background,
      canvasColor: p.background,
      splashFactory: InkSparkle.splashFactory,
      extensions: [p],
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: p.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 68,
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: p.accentSoft,
        elevation: 0,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textTheme.labelSmall!.copyWith(
            color: states.contains(WidgetState.selected)
                ? p.textPrimary
                : p.textSecondary,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 24,
            color: states.contains(WidgetState.selected)
                ? p.accent
                : p.textSecondary,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: p.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: isDark ? BorderSide(color: p.border) : BorderSide.none,
        ),
      ),
      dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),
      iconTheme: IconThemeData(color: p.textPrimary, size: 22),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.elevated,
        hintStyle: textTheme.bodyLarge!.copyWith(color: p.textSecondary),
        labelStyle: textTheme.bodyMedium!.copyWith(color: p.textSecondary),
        prefixIconColor: p.textSecondary,
        suffixIconColor: p.textSecondary,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md + 2,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.chipAll,
          borderSide: BorderSide(color: p.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.chipAll,
          borderSide: BorderSide(color: isDark ? p.border : p.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.chipAll,
          borderSide: BorderSide(color: p.accent, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.accent,
          foregroundColor: p.onAccent,
          disabledBackgroundColor: p.border,
          minimumSize: const Size(kMinTapTarget, 52),
          textStyle: textTheme.labelLarge!.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.chipAll),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.textPrimary,
          minimumSize: const Size(kMinTapTarget, 52),
          side: BorderSide(color: p.border),
          textStyle: textTheme.labelLarge!.copyWith(
            fontWeight: FontWeight.w600,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.chipAll),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.accent,
          minimumSize: const Size(kMinTapTarget, kMinTapTarget),
          textStyle: textTheme.labelLarge!.copyWith(
            fontWeight: FontWeight.w600,
          ),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.chipAll),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: p.textPrimary,
          minimumSize: const Size(kMinTapTarget, kMinTapTarget),
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: p.accent,
        inactiveTrackColor: p.border,
        thumbColor: p.accent,
        overlayColor: p.accentSoft,
        valueIndicatorColor: p.elevated,
        valueIndicatorTextStyle: textTheme.labelMedium,
        trackHeight: 4,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) =>
              s.contains(WidgetState.selected) ? p.onAccent : p.textSecondary,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? p.accent : p.elevated,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? p.accent : p.border,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) =>
              s.contains(WidgetState.selected) ? p.accent : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(p.onAccent),
        side: BorderSide(color: p.textSecondary, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: p.surface,
        showDragHandle: true,
        dragHandleColor: p.border,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetTop),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.cardAll),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? p.elevated : p.textPrimary,
        contentTextStyle: textTheme.bodyMedium!.copyWith(
          color: isDark ? p.textPrimary : p.surface,
        ),
        actionTextColor: isDark ? p.accent : BrandColors.emerald,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.chipAll),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.accent,
        linearTrackColor: p.border,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: p.textSecondary,
        textColor: p.textPrimary,
        minVerticalPadding: AppSpacing.md,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutter,
        ),
        titleTextStyle: textTheme.bodyLarge!.copyWith(
          fontWeight: FontWeight.w500,
        ),
        subtitleTextStyle: textTheme.bodySmall,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: p.elevated,
          borderRadius: AppRadius.chipAll,
          border: Border.all(color: p.border),
        ),
        textStyle: textTheme.bodySmall!.copyWith(color: p.textPrimary),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: p.surface,
        surfaceTintColor: Colors.transparent,
        rangePickerBackgroundColor: p.surface,
        rangeSelectionBackgroundColor: p.accentSoft,
      ),
    );
  }

  static TextTheme _textTheme(AppPalette p) {
    TextStyle s(
      double size,
      FontWeight weight, {
      double height = 1.3,
      double spacing = 0,
      Color? color,
    }) => TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: spacing,
      color: color ?? p.textPrimary,
      fontFeatures: _tabular,
    );

    return TextTheme(
      displayLarge: s(44, FontWeight.w800, height: 1.1, spacing: -1.2),
      displayMedium: s(36, FontWeight.w800, height: 1.1, spacing: -1),
      displaySmall: s(30, FontWeight.w800, height: 1.15, spacing: -0.8),
      headlineLarge: s(28, FontWeight.w700, height: 1.2, spacing: -0.6),
      headlineMedium: s(24, FontWeight.w700, height: 1.2, spacing: -0.4),
      headlineSmall: s(20, FontWeight.w700, height: 1.25, spacing: -0.3),
      titleLarge: s(18, FontWeight.w700, spacing: -0.2),
      titleMedium: s(16, FontWeight.w600, spacing: -0.1),
      titleSmall: s(14, FontWeight.w600),
      bodyLarge: s(16, FontWeight.w400, height: 1.45),
      bodyMedium: s(14, FontWeight.w400, height: 1.45),
      bodySmall: s(12.5, FontWeight.w400, height: 1.4, color: p.textSecondary),
      labelLarge: s(14, FontWeight.w600),
      labelMedium: s(12.5, FontWeight.w600),
      labelSmall: s(11.5, FontWeight.w600, spacing: 0.2),
    );
  }
}

/// Numeric display helpers built on the active text theme.
extension AppTextStyles on TextTheme {
  /// Large hero price on the detail screen.
  TextStyle get priceHero => displaySmall!;

  /// Bold price on cards.
  TextStyle get priceCard =>
      headlineSmall!.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.4);

  /// Uppercase micro-label used above stats.
  TextStyle get overline =>
      labelSmall!.copyWith(letterSpacing: 0.8, fontWeight: FontWeight.w700);
}
