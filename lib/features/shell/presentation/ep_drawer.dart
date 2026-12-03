import 'package:eventpass_poc/core/settings/settings_cubit.dart';
import 'package:eventpass_poc/core/settings/settings_repository.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_badge.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:eventpass_poc/features/shell/presentation/menu_destination.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class EpDrawer extends StatelessWidget {
  const EpDrawer({required this.onSelected, super.key});

  final ValueChanged<MenuDestination> onSelected;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final settings = context.watch<SettingsCubit>().state;
    return Drawer(
      width: MediaQuery.sizeOf(context).width * 0.7,
      backgroundColor: c.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [c.surface, Color.lerp(c.surface, c.background, 0.9)!],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(EpSpacing.xl, EpSpacing.lg, EpSpacing.lg, EpSpacing.lg),
                child: Row(
                  children: [
                    Expanded(child: Text('Menu', style: context.text.headline.copyWith(fontSize: 19))),
                    EpCircleIconButton(
                      icon: LucideIcons.x,
                      semanticLabel: 'Close menu',
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              const Divider(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: EpSpacing.md),
                  children: [
                    for (final d in MenuDestination.values)
                      _DrawerItem(destination: d, onTap: () => onSelected(d)),
                  ],
                ),
              ),
              const Divider(),
              Padding(
                padding: const EdgeInsets.all(EpSpacing.lg),
                child: Column(
                  children: [
                    _SettingTile(
                      icon: LucideIcons.dollarSign,
                      label: 'Currency',
                      value: settings.currency.code,
                      onTap: () => _pickCurrency(context),
                    ),
                    const SizedBox(height: EpSpacing.sm),
                    _SettingTile(
                      icon: LucideIcons.moon,
                      label: 'Theme',
                      value: themeLabel(settings.themeMode),
                      onTap: () => _pickTheme(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String themeLabel(ThemeMode mode) => switch (mode) {
    ThemeMode.light => 'Light',
    ThemeMode.dark => 'Dark',
    ThemeMode.system => 'System',
  };

  Future<void> _pickCurrency(BuildContext context) async {
    final cubit = context.read<SettingsCubit>();
    final picked = await _showOptions<Currency>(
      context,
      title: 'Currency',
      options: Currency.values,
      selected: cubit.state.currency,
      labelOf: (c) => c.code,
    );
    if (picked != null) await cubit.setCurrency(picked);
  }

  Future<void> _pickTheme(BuildContext context) async {
    final cubit = context.read<SettingsCubit>();
    final picked = await _showOptions<ThemeMode>(
      context,
      title: 'Theme',
      options: const [ThemeMode.light, ThemeMode.dark, ThemeMode.system],
      selected: cubit.state.themeMode,
      labelOf: themeLabel,
    );
    if (picked != null) await cubit.setThemeMode(picked);
  }

  Future<T?> _showOptions<T>(
    BuildContext context, {
    required String title,
    required List<T> options,
    required T selected,
    required String Function(T) labelOf,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(EpRadius.xl)),
      ),
      builder: (sheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: EpSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(EpSpacing.xl, 0, EpSpacing.xl, EpSpacing.sm),
                child: Text(title, style: sheet.text.sectionTitle),
              ),
              for (final option in options)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: EpSpacing.xl),
                  title: Text(labelOf(option), style: sheet.text.title),
                  trailing: option == selected ? Icon(LucideIcons.check, color: sheet.colors.primary) : null,
                  onTap: () => Navigator.of(sheet).pop(option),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({required this.destination, required this.onTap});

  final MenuDestination destination;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final color = destination.highlighted ? c.primary : c.textPrimary;
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: EpSpacing.xxl + EpSpacing.xs),
          child: Row(
            children: [
              Icon(
                destination.icon,
                size: EpSizes.iconLg,
                color: destination.highlighted ? c.primary : c.textSecondary,
              ),
              const SizedBox(width: EpSpacing.md),
              Text(
                destination.label,
                style: context.text.title.copyWith(fontWeight: FontWeight.w500, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({required this.icon, required this.label, required this.value, required this.onTap});

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    const radius = BorderRadius.all(Radius.circular(14));
    return Material(
      color: c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: c.border),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: EpSpacing.lg, vertical: EpSpacing.md),
          child: Row(
            children: [
              Icon(icon, size: 18, color: c.textSecondary),
              const SizedBox(width: EpSpacing.md),
              Expanded(
                child: Text(label, style: context.text.title.copyWith(fontWeight: FontWeight.w500)),
              ),
              EpValuePill(label: value),
            ],
          ),
        ),
      ),
    );
  }
}
