import 'package:flutter/material.dart';

abstract final class EpSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double page = lg;
  static const double section = xxxl;
}

abstract final class EpRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlAll = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}

abstract final class EpSizes {
  static const double headerHeight = 60;
  static const double bottomNavHeight = 64;
  static const double buttonHeight = 44;
  static const double chipHeight = 40;
  static const double badgeHeight = 26;
  static const double searchHeight = 52;
  static const double fieldHeight = 48;
  static const double iconSm = 14;
  static const double iconMd = 20;
  static const double iconLg = 22;
  static const double iconNav = 24;
}

abstract final class EpShadows {
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x0F111827), blurRadius: 3, offset: Offset(0, 1)),
  ];

  static const List<BoxShadow> floating = [
    BoxShadow(color: Color(0x1A000000), blurRadius: 8, offset: Offset(0, 2)),
  ];

  static List<BoxShadow> primary(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: 0.30),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];
}
