import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';

class EpChip extends StatelessWidget {
  const EpChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.compact = false,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? c.primary : c.surface,
        shape: StadiumBorder(side: BorderSide(color: selected ? c.primary : c.border)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            height: compact ? 32 : EpSizes.chipHeight,
            padding: EdgeInsets.symmetric(horizontal: compact ? EpSpacing.md : 18),
            child: Center(
              widthFactor: 1,
              child: Text(
                label,
                style: context.text.label.copyWith(
                  fontSize: compact ? 13 : 15,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? c.onPrimary : c.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EpChipGroup<T> extends StatelessWidget {
  const EpChipGroup({
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
    this.scrollable = true,
    this.compact = false,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final List<T> values;
  final T? selected;
  final String Function(T) labelOf;
  final ValueChanged<T> onSelected;
  final bool scrollable;
  final bool compact;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final chips = [
      for (final v in values)
        EpChip(
          label: labelOf(v),
          selected: v == selected,
          compact: compact,
          onTap: () => onSelected(v),
        ),
    ];
    if (!scrollable) {
      return Padding(
        padding: padding,
        child: Wrap(spacing: EpSpacing.sm, runSpacing: EpSpacing.sm, children: chips),
      );
    }
    return SizedBox(
      height: compact ? 32 : EpSizes.chipHeight,
      child: ListView.separated(
        padding: padding,
        scrollDirection: Axis.horizontal,
        itemCount: chips.length,
        separatorBuilder: (_, _) => const SizedBox(width: EpSpacing.sm),
        itemBuilder: (_, i) => chips[i],
      ),
    );
  }
}
