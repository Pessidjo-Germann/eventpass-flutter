import 'package:eventpass_poc/core/theme/app_colors.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_badge.dart';
import 'package:eventpass_poc/data/models/gallery.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class GalleryTile extends StatelessWidget {
  const GalleryTile({required this.gallery, required this.onTap, super.key});

  static const double width = 175;
  static const double imageHeight = 132;
  static const double height = imageHeight + 56;

  final Gallery gallery;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final base = CategoryColors.of(gallery.category);
    final hsl = HSLColor.fromColor(base);
    final deep = hsl.withLightness((hsl.lightness * 0.3).clamp(0, 1)).toColor();
    return SizedBox(
      width: width,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: EpRadius.mdAll,
              child: SizedBox(
                height: imageHeight,
                width: width,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(-0.3, -0.4),
                          radius: 1.1,
                          colors: [base, deep],
                        ),
                      ),
                    ),
                    Center(
                      child: Icon(LucideIcons.images, size: 36, color: Colors.white.withValues(alpha: 0.5)),
                    ),
                    Positioned(
                      right: EpSpacing.sm,
                      bottom: EpSpacing.sm,
                      child: EpBadge.photoCount(context, gallery.photoCount),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: EpSpacing.sm),
            Text(
              '${gallery.emoji} ${gallery.title}',
              style: context.text.label.copyWith(fontSize: 15, fontWeight: FontWeight.w700),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: EpSpacing.xxs),
            Text(
              '${gallery.emoji} ${gallery.subtitle} ${gallery.emoji}',
              style: context.text.caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
