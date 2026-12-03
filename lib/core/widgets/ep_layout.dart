import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';

class EpSectionHeader extends StatelessWidget {
  const EpSectionHeader({
    required this.title,
    this.icon,
    this.iconColor,
    this.subtitle,
    this.trailingText,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final IconData? icon;
  final Color? iconColor;
  final String? subtitle;
  final String? trailingText;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: EpSizes.iconMd, color: iconColor ?? c.primary),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: Row(
            children: [
              Flexible(
                flex: 3,
                child: Text(
                  title,
                  style: context.text.sectionTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(width: EpSpacing.sm),
                Flexible(
                  flex: 2,
                  child: Text(
                    subtitle!,
                    style: context.text.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailingText != null) Text(trailingText!, style: context.text.body),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: EpSpacing.sm),
              child: Text(
                actionLabel!,
                style: context.text.label.copyWith(color: c.primary),
              ),
            ),
          ),
      ],
    );
  }
}

class EpSurfaceCard extends StatelessWidget {
  const EpSurfaceCard({
    required this.child,
    this.padding = const EdgeInsets.all(EpSpacing.lg),
    this.radius = EpRadius.lgAll,
    this.onTap,
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;
  final BorderRadius radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: radius, boxShadow: EpShadows.card),
      child: Material(
        color: c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: c.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class EpIconTile extends StatelessWidget {
  const EpIconTile({
    required this.icon,
    required this.background,
    required this.foreground,
    this.size = 48,
    super.key,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: background, borderRadius: EpRadius.mdAll),
      child: Icon(icon, size: size * 0.46, color: foreground),
    );
  }
}

class EpAvatarRing extends StatelessWidget {
  const EpAvatarRing({
    required this.initials,
    this.size = 44,
    this.image,
    this.ringWidth = 2.5,
    super.key,
  });

  final String initials;
  final double size;
  final ImageProvider? image;
  final double ringWidth;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(ringWidth),
      decoration: BoxDecoration(shape: BoxShape.circle, color: c.primaryRing),
      child: Container(
        padding: EdgeInsets.all(ringWidth * 0.6),
        decoration: BoxDecoration(shape: BoxShape.circle, color: c.surface),
        child: ClipOval(
          child: image != null
              ? Image(image: image!, fit: BoxFit.cover)
              : ColoredBox(
                  color: c.primarySoft,
                  child: Center(
                    child: Text(
                      initials,
                      style: context.text.label.copyWith(color: c.primary, fontSize: size * 0.28),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

class EpProgressBar extends StatelessWidget {
  const EpProgressBar({required this.value, this.height = 6, super.key});

  final double value;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ClipRRect(
      borderRadius: EpRadius.pillAll,
      child: LinearProgressIndicator(
        value: value.clamp(0, 1),
        minHeight: height,
        color: c.primary,
        backgroundColor: c.border,
      ),
    );
  }
}
