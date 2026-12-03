import 'package:flutter/material.dart';

@immutable
class EpColors extends ThemeExtension<EpColors> {
  const EpColors({
    required this.primary,
    required this.primaryPressed,
    required this.primarySoft,
    required this.primaryRing,
    required this.onPrimary,
    required this.brandIndigo,
    required this.background,
    required this.surface,
    required this.border,
    required this.divider,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.trophySoft,
    required this.info,
    required this.heart,
    required this.scrim,
    required this.overlayDark,
    required this.overlayLight,
    required this.rankGold,
    required this.rankSilver,
    required this.rankBronze,
  });

  static const light = EpColors(
    primary: Color(0xFF9333EA),
    primaryPressed: Color(0xFF7E22CE),
    primarySoft: Color(0xFFF3E8FF),
    primaryRing: Color(0xFFD8B4FE),
    onPrimary: Color(0xFFFFFFFF),
    brandIndigo: Color(0xFF5B4CF0),
    background: Color(0xFFF9FAFB),
    surface: Color(0xFFFFFFFF),
    border: Color(0xFFE5E7EB),
    divider: Color(0xFFEEEEF0),
    textPrimary: Color(0xFF111827),
    textSecondary: Color(0xFF4B5563),
    textTertiary: Color(0xFF9CA3AF),
    success: Color(0xFF16A34A),
    successSoft: Color(0xFFDCFCE7),
    warning: Color(0xFFEA580C),
    warningSoft: Color(0xFFFFEDD5),
    trophySoft: Color(0xFFFEF3C7),
    info: Color(0xFF4F46E5),
    heart: Color(0xFFEF4444),
    scrim: Color(0x73000000),
    overlayDark: Color(0x99000000),
    overlayLight: Color(0xE6FFFFFF),
    rankGold: Color(0xFFF59E0B),
    rankSilver: Color(0xFF94A3B8),
    rankBronze: Color(0xFFEA580C),
  );

  static const dark = EpColors(
    primary: Color(0xFFA855F7),
    primaryPressed: Color(0xFF9333EA),
    primarySoft: Color(0xFF2E1A47),
    primaryRing: Color(0xFF6B21A8),
    onPrimary: Color(0xFFFFFFFF),
    brandIndigo: Color(0xFF818CF8),
    background: Color(0xFF0B0B12),
    surface: Color(0xFF16161F),
    border: Color(0xFF2A2A35),
    divider: Color(0xFF23232C),
    textPrimary: Color(0xFFF4F4F5),
    textSecondary: Color(0xFFA1A1AA),
    textTertiary: Color(0xFF71717A),
    success: Color(0xFF22C55E),
    successSoft: Color(0xFF12301E),
    warning: Color(0xFFFB923C),
    warningSoft: Color(0xFF3A2212),
    trophySoft: Color(0xFF3A2E12),
    info: Color(0xFF6366F1),
    heart: Color(0xFFF87171),
    scrim: Color(0x99000000),
    overlayDark: Color(0x99000000),
    overlayLight: Color(0xE6FFFFFF),
    rankGold: Color(0xFFFBBF24),
    rankSilver: Color(0xFFCBD5E1),
    rankBronze: Color(0xFFFB923C),
  );

  final Color primary;
  final Color primaryPressed;
  final Color primarySoft;
  final Color primaryRing;
  final Color onPrimary;
  final Color brandIndigo;
  final Color background;
  final Color surface;
  final Color border;
  final Color divider;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color trophySoft;
  final Color info;
  final Color heart;
  final Color scrim;
  final Color overlayDark;
  final Color overlayLight;
  final Color rankGold;
  final Color rankSilver;
  final Color rankBronze;

  @override
  EpColors copyWith({Color? primary, Color? background, Color? surface}) {
    return EpColors(
      primary: primary ?? this.primary,
      primaryPressed: primaryPressed,
      primarySoft: primarySoft,
      primaryRing: primaryRing,
      onPrimary: onPrimary,
      brandIndigo: brandIndigo,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      border: border,
      divider: divider,
      textPrimary: textPrimary,
      textSecondary: textSecondary,
      textTertiary: textTertiary,
      success: success,
      successSoft: successSoft,
      warning: warning,
      warningSoft: warningSoft,
      trophySoft: trophySoft,
      info: info,
      heart: heart,
      scrim: scrim,
      overlayDark: overlayDark,
      overlayLight: overlayLight,
      rankGold: rankGold,
      rankSilver: rankSilver,
      rankBronze: rankBronze,
    );
  }

  @override
  EpColors lerp(EpColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return EpColors(
      primary: l(primary, other.primary),
      primaryPressed: l(primaryPressed, other.primaryPressed),
      primarySoft: l(primarySoft, other.primarySoft),
      primaryRing: l(primaryRing, other.primaryRing),
      onPrimary: l(onPrimary, other.onPrimary),
      brandIndigo: l(brandIndigo, other.brandIndigo),
      background: l(background, other.background),
      surface: l(surface, other.surface),
      border: l(border, other.border),
      divider: l(divider, other.divider),
      textPrimary: l(textPrimary, other.textPrimary),
      textSecondary: l(textSecondary, other.textSecondary),
      textTertiary: l(textTertiary, other.textTertiary),
      success: l(success, other.success),
      successSoft: l(successSoft, other.successSoft),
      warning: l(warning, other.warning),
      warningSoft: l(warningSoft, other.warningSoft),
      trophySoft: l(trophySoft, other.trophySoft),
      info: l(info, other.info),
      heart: l(heart, other.heart),
      scrim: l(scrim, other.scrim),
      overlayDark: l(overlayDark, other.overlayDark),
      overlayLight: l(overlayLight, other.overlayLight),
      rankGold: l(rankGold, other.rankGold),
      rankSilver: l(rankSilver, other.rankSilver),
      rankBronze: l(rankBronze, other.rankBronze),
    );
  }
}

abstract final class CategoryColors {
  static const Map<String, Color> byName = {
    'Arts & Theatre': Color(0xFFE11D74),
    'Nightlife & Parties': Color(0xFF9333EA),
    'Concerts': Color(0xFF2563EB),
    'Sports': Color(0xFF16A34A),
    'Cultural': Color(0xFFD97706),
  };

  static const fallback = Color(0xFF6B7280);

  static Color of(String category) => byName[category] ?? fallback;
}
