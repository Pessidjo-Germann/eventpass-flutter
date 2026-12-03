import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';

class EpPrimaryButton extends StatelessWidget {
  const EpPrimaryButton({
    required this.label,
    required this.onPressed,
    this.leadingIcon,
    this.trailingIcon,
    this.expanded = false,
    this.elevated = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final bool expanded;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final content = Row(
      mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leadingIcon != null) ...[
          Icon(leadingIcon, size: 18, color: c.onPrimary),
          const SizedBox(width: EpSpacing.sm),
        ],
        Text(
          label,
          style: context.text.label.copyWith(color: c.onPrimary, fontSize: 15, fontWeight: FontWeight.w700),
        ),
        if (trailingIcon != null) ...[
          const SizedBox(width: EpSpacing.sm),
          Icon(trailingIcon, size: 18, color: c.onPrimary),
        ],
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: EpRadius.mdAll,
        boxShadow: elevated && onPressed != null ? EpShadows.primary(c.primary) : null,
      ),
      child: Material(
        color: onPressed == null ? c.textTertiary : c.primary,
        borderRadius: EpRadius.mdAll,
        child: InkWell(
          onTap: onPressed,
          borderRadius: EpRadius.mdAll,
          highlightColor: c.primaryPressed.withValues(alpha: 0.4),
          child: Container(
            height: EpSizes.buttonHeight,
            padding: const EdgeInsets.symmetric(horizontal: EpSpacing.xxl),
            child: Center(widthFactor: expanded ? null : 1, child: content),
          ),
        ),
      ),
    );
  }
}

class EpCircleIconButton extends StatelessWidget {
  const EpCircleIconButton({
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.size = 48,
    super.key,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String semanticLabel;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: DecoratedBox(
        decoration: const BoxDecoration(shape: BoxShape.circle, boxShadow: EpShadows.floating),
        child: Material(
          color: c.surface,
          shape: CircleBorder(side: BorderSide(color: c.divider)),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: SizedBox.square(
              dimension: size,
              child: Icon(icon, size: EpSizes.iconMd, color: c.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
