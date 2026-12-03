import 'package:flutter/material.dart';

@immutable
class EpTextStyles extends ThemeExtension<EpTextStyles> {
  const EpTextStyles({
    required this.display,
    required this.headline,
    required this.sectionTitle,
    required this.cardTitle,
    required this.title,
    required this.bodyLarge,
    required this.body,
    required this.label,
    required this.caption,
    required this.micro,
  });

  factory EpTextStyles.withColor(Color primary, Color secondary) {
    TextStyle s(double size, FontWeight w, double h, Color c) => TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: w,
      height: h,
      color: c,
      letterSpacing: 0,
    );
    return EpTextStyles(
      display: s(34, FontWeight.w800, 1.15, primary).copyWith(letterSpacing: -0.5),
      headline: s(22, FontWeight.w700, 1.25, primary),
      sectionTitle: s(20, FontWeight.w700, 1.3, primary),
      cardTitle: s(18, FontWeight.w700, 1.3, primary),
      title: s(16, FontWeight.w600, 1.35, primary),
      bodyLarge: s(17, FontWeight.w400, 1.5, secondary),
      body: s(15, FontWeight.w400, 1.45, secondary),
      label: s(14, FontWeight.w600, 1.2, primary),
      caption: s(13, FontWeight.w500, 1.2, secondary),
      micro: s(12, FontWeight.w400, 1.2, secondary),
    );
  }

  static const fontFamily = 'Inter';

  final TextStyle display;
  final TextStyle headline;
  final TextStyle sectionTitle;
  final TextStyle cardTitle;
  final TextStyle title;
  final TextStyle bodyLarge;
  final TextStyle body;
  final TextStyle label;
  final TextStyle caption;
  final TextStyle micro;

  @override
  EpTextStyles copyWith({TextStyle? display, TextStyle? body}) {
    return EpTextStyles(
      display: display ?? this.display,
      headline: headline,
      sectionTitle: sectionTitle,
      cardTitle: cardTitle,
      title: title,
      bodyLarge: bodyLarge,
      body: body ?? this.body,
      label: label,
      caption: caption,
      micro: micro,
    );
  }

  @override
  EpTextStyles lerp(EpTextStyles? other, double t) {
    if (other == null) return this;
    TextStyle l(TextStyle a, TextStyle b) => TextStyle.lerp(a, b, t)!;
    return EpTextStyles(
      display: l(display, other.display),
      headline: l(headline, other.headline),
      sectionTitle: l(sectionTitle, other.sectionTitle),
      cardTitle: l(cardTitle, other.cardTitle),
      title: l(title, other.title),
      bodyLarge: l(bodyLarge, other.bodyLarge),
      body: l(body, other.body),
      label: l(label, other.label),
      caption: l(caption, other.caption),
      micro: l(micro, other.micro),
    );
  }
}
