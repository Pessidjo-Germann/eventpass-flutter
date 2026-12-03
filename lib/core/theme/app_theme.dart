import 'package:eventpass_poc/core/theme/app_colors.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/theme/app_typography.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(EpColors.light, Brightness.light);
  static ThemeData get dark => _build(EpColors.dark, Brightness.dark);

  static ThemeData _build(EpColors c, Brightness brightness) {
    final text = EpTextStyles.withColor(c.textPrimary, c.textSecondary);
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.onPrimary,
      primaryContainer: c.primarySoft,
      onPrimaryContainer: c.primary,
      secondary: c.brandIndigo,
      onSecondary: c.onPrimary,
      error: const Color(0xFFDC2626),
      onError: Colors.white,
      surface: c.surface,
      onSurface: c.textPrimary,
      onSurfaceVariant: c.textSecondary,
      outline: c.border,
      outlineVariant: c.divider,
      scrim: c.scrim,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: EpTextStyles.fontFamily,
      scaffoldBackgroundColor: c.background,
      splashFactory: InkSparkle.splashFactory,
      dividerTheme: DividerThemeData(color: c.divider, thickness: 1, space: 1),
      iconTheme: IconThemeData(color: c.textPrimary, size: EpSizes.iconLg),
      textTheme: TextTheme(
        displaySmall: text.display,
        headlineSmall: text.headline,
        titleLarge: text.sectionTitle,
        titleMedium: text.title,
        bodyLarge: text.bodyLarge,
        bodyMedium: text.body,
        labelLarge: text.label,
        bodySmall: text.caption,
        labelSmall: text.micro,
      ),
      cardTheme: CardThemeData(
        color: c.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: EpRadius.lgAll,
          side: BorderSide(color: c.border),
        ),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: c.surface,
        scrimColor: c.scrim,
        shape: const RoundedRectangleBorder(),
        endShape: const RoundedRectangleBorder(),
      ),
      extensions: [c, text],
    );
  }
}

extension EpThemeContext on BuildContext {
  EpColors get colors => Theme.of(this).extension<EpColors>()!;
  EpTextStyles get text => Theme.of(this).extension<EpTextStyles>()!;
}
