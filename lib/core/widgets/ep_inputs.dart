import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class EpSearchBar extends StatelessWidget {
  const EpSearchBar({
    this.controller,
    this.onChanged,
    this.onLocationTap,
    this.onCalendarTap,
    this.hintText = 'Search events, venues, towns...',
    super.key,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onLocationTap;
  final VoidCallback? onCalendarTap;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      height: EpSizes.searchHeight,
      padding: const EdgeInsets.only(left: EpSpacing.lg, right: EpSpacing.sm),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: EpRadius.pillAll,
        border: Border.all(color: c.border),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.search, size: EpSizes.iconLg, color: c.textSecondary),
          const SizedBox(width: EpSpacing.sm),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: context.text.bodyLarge.copyWith(color: c.textPrimary),
              cursorColor: c.primary,
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: hintText,
                hintStyle: context.text.bodyLarge.copyWith(color: c.textSecondary),
              ),
            ),
          ),
          _PillAction(onTap: onLocationTap),
          Container(
            width: 1,
            height: 24,
            margin: const EdgeInsets.symmetric(horizontal: EpSpacing.sm),
            color: c.border,
          ),
          IconButton(
            tooltip: 'Pick a date',
            onPressed: onCalendarTap,
            visualDensity: VisualDensity.compact,
            icon: Icon(LucideIcons.calendarDays, size: 18, color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _PillAction extends StatelessWidget {
  const _PillAction({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: 'Events near me',
      child: Material(
        color: c.primarySoft,
        borderRadius: EpRadius.pillAll,
        child: InkWell(
          borderRadius: EpRadius.pillAll,
          onTap: onTap,
          child: SizedBox(
            width: 34,
            height: 24,
            child: Icon(LucideIcons.navigation, size: 14, color: c.primary),
          ),
        ),
      ),
    );
  }
}

class EpDropdownField<T> extends StatelessWidget {
  const EpDropdownField({
    required this.value,
    required this.items,
    required this.labelOf,
    required this.onChanged,
    super.key,
  });

  final T value;
  final List<T> items;
  final String Function(T) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      height: EpSizes.fieldHeight,
      padding: const EdgeInsets.symmetric(horizontal: EpSpacing.lg),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: EpRadius.mdAll,
        border: Border.all(color: c.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          borderRadius: EpRadius.mdAll,
          dropdownColor: c.surface,
          icon: Icon(LucideIcons.chevronDown, size: 18, color: c.textSecondary),
          style: context.text.body.copyWith(color: c.textPrimary),
          items: [
            for (final item in items) DropdownMenuItem(value: item, child: Text(labelOf(item))),
          ],
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}
