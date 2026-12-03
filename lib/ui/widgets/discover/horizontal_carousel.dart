import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';

class HorizontalCarousel extends StatelessWidget {
  const HorizontalCarousel({
    required this.height,
    required this.itemCount,
    required this.itemBuilder,
    this.spacing = EpSpacing.lg,
    super.key,
  });

  final double height;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: EpSpacing.page),
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(width: spacing),
        itemBuilder: itemBuilder,
      ),
    );
  }
}
