import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class PromoterCard extends StatelessWidget {
  const PromoterCard({required this.promoter, required this.onTap, super.key});

  static const double width = 228;
  static const double height = 214;

  final Promoter promoter;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SizedBox(
      width: width,
      child: EpSurfaceCard(
        onTap: onTap,
        padding: const EdgeInsets.fromLTRB(EpSpacing.lg, EpSpacing.xl, EpSpacing.lg, EpSpacing.lg),
        child: Column(
          children: [
            EpAvatarRing(initials: promoter.initials, size: 84, ringWidth: 3),
            const SizedBox(height: EpSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    promoter.name,
                    style: context.text.label.copyWith(fontSize: 15, fontWeight: FontWeight.w700),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (promoter.verified) ...[
                  const SizedBox(width: EpSpacing.xs),
                  Icon(LucideIcons.badgeCheck, size: 16, color: c.primary),
                ],
              ],
            ),
            if (promoter.bio != null) ...[
              const SizedBox(height: EpSpacing.xs),
              Text(
                promoter.bio!,
                style: context.text.caption,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: EpSpacing.sm),
            Text('@${promoter.handle}', style: context.text.caption.copyWith(color: c.primaryRing)),
          ],
        ),
      ),
    );
  }
}
