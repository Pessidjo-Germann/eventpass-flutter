import 'package:eventpass_poc/core/theme/app_colors.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class EpBadge extends StatelessWidget {
  const EpBadge({
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
    super.key,
  });

  factory EpBadge.category(String category) => EpBadge(
    label: category,
    background: CategoryColors.of(category),
    foreground: Colors.white,
  );

  factory EpBadge.price(BuildContext context, String label) => EpBadge(
    label: label,
    background: context.colors.overlayLight,
    foreground: EpColors.light.textPrimary,
  );

  factory EpBadge.recurrence(BuildContext context, String label) => EpBadge(
    label: label,
    icon: LucideIcons.calendarDays,
    background: context.colors.info,
    foreground: Colors.white,
  );

  factory EpBadge.concluded(BuildContext context) => EpBadge(
    label: 'Concluded',
    icon: LucideIcons.circleCheck,
    background: context.colors.overlayDark,
    foreground: Colors.white,
  );

  factory EpBadge.verified(BuildContext context) => EpBadge(
    label: 'Verified',
    icon: LucideIcons.circleCheck,
    background: context.colors.successSoft,
    foreground: context.colors.success,
  );

  factory EpBadge.founding(BuildContext context) => EpBadge(
    label: 'Founding Promoter',
    icon: LucideIcons.crown,
    background: context.colors.warningSoft,
    foreground: context.colors.warning,
  );

  factory EpBadge.photoCount(BuildContext context, int count) => EpBadge(
    label: '$count',
    icon: LucideIcons.camera,
    background: context.colors.overlayDark,
    foreground: Colors.white,
  );

  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: EpSizes.badgeHeight,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(color: background, borderRadius: EpRadius.pillAll),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: EpSizes.iconSm, color: foreground),
            const SizedBox(width: EpSpacing.xs),
          ],
          Text(
            label,
            style: context.text.caption.copyWith(color: foreground, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class EpValuePill extends StatelessWidget {
  const EpValuePill({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: EpRadius.pillAll,
        border: Border.all(color: context.colors.border),
      ),
      child: Text(
        label,
        style: context.text.micro.copyWith(color: context.colors.textPrimary, fontWeight: FontWeight.w700),
      ),
    );
  }
}
