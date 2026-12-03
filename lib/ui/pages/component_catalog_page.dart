import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/blocs/settings/settings_cubit.dart';
import 'package:eventpass_poc/core/formatting/money_formatter.dart';
import 'package:eventpass_poc/core/theme/app_colors.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_badge.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:eventpass_poc/core/widgets/ep_chips.dart';
import 'package:eventpass_poc/core/widgets/ep_chrome.dart';
import 'package:eventpass_poc/core/widgets/ep_inputs.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class ComponentCatalogPage extends StatefulWidget {
  const ComponentCatalogPage({super.key});

  @override
  State<ComponentCatalogPage> createState() => _ComponentCatalogPageState();
}

class _ComponentCatalogPageState extends State<ComponentCatalogPage> {
  static const _filters = ['Upcoming', 'Featured', 'This Month', 'Just Listed'];
  static const _periods = ['This Month', 'All Time'];
  static const _categories = ['All categories', 'Arts & Theatre', 'Nightlife & Parties'];
  static const _gap = SizedBox(height: EpSpacing.section);

  String _filter = _filters.first;
  String _period = _periods.first;
  String _category = _categories.first;
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final settings = context.watch<SettingsCubit>();
    final isDark = settings.state.themeMode == ThemeMode.dark;
    return Scaffold(
      appBar: EpAppHeader(
        cartCount: 2,
        onCart: () {},
        onMenu: () => settings.setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark),
      ),
      bottomNavigationBar: EpBottomNav(
        items: EpBottomNav.defaultItems,
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(EpSpacing.page, EpSpacing.xl, EpSpacing.page, EpSpacing.section),
        children: [
          Text('Design System', style: context.text.display, textAlign: TextAlign.center),
          const SizedBox(height: EpSpacing.sm),
          Text(
            'Tap the menu icon to toggle ${isDark ? 'light' : 'dark'} theme.',
            style: context.text.bodyLarge,
            textAlign: TextAlign.center,
          ),
          _gap,
          const EpSectionHeader(title: 'Colors', icon: LucideIcons.palette),
          const SizedBox(height: EpSpacing.md),
          Wrap(
            spacing: EpSpacing.sm,
            runSpacing: EpSpacing.sm,
            children: [
              for (final swatch in {
                'primary': c.primary,
                'soft': c.primarySoft,
                'ring': c.primaryRing,
                'indigo': c.brandIndigo,
                'bg': c.background,
                'surface': c.surface,
                'border': c.border,
                'text': c.textPrimary,
                'success': c.success,
                'warning': c.warning,
                'info': c.info,
                ...CategoryColors.byName,
              }.entries)
                _Swatch(name: swatch.key, color: swatch.value),
            ],
          ),
          _gap,
          const EpSectionHeader(title: 'Typography', icon: LucideIcons.type),
          const SizedBox(height: EpSpacing.md),
          Text('Headline 22', style: context.text.headline),
          Text('Section title 20', style: context.text.sectionTitle),
          Text('Card title 18', style: context.text.cardTitle),
          Text('Title 16', style: context.text.title),
          Text('Body large 17', style: context.text.bodyLarge),
          Text('Body 15', style: context.text.body),
          Text('Caption 13', style: context.text.caption),
          _gap,
          const EpSectionHeader(
            title: 'Upcoming Events',
            icon: LucideIcons.calendarDays,
            trailingText: '6 events found',
          ),
          const SizedBox(height: EpSpacing.md),
          EpSectionHeader(
            title: 'Featured Promoters',
            icon: LucideIcons.mic,
            subtitle: 'Verified event organizers',
            actionLabel: 'View all',
            onAction: () {},
          ),
          const SizedBox(height: EpSpacing.md),
          EpSectionHeader(title: 'Past Events', icon: LucideIcons.history, iconColor: c.textPrimary),
          _gap,
          const EpSearchBar(),
          const SizedBox(height: EpSpacing.md),
          Center(
            child: FractionallySizedBox(
              widthFactor: 0.72,
              child: EpDropdownField<String>(
                value: _category,
                items: _categories,
                labelOf: (v) => v,
                onChanged: (v) => setState(() => _category = v),
              ),
            ),
          ),
          const SizedBox(height: EpSpacing.xl),
          EpChipGroup<String>(
            values: _filters,
            selected: _filter,
            labelOf: (v) => v,
            onSelected: (v) => setState(() => _filter = v),
          ),
          const SizedBox(height: EpSpacing.md),
          EpChipGroup<String>(
            values: _periods,
            selected: _period,
            compact: true,
            scrollable: false,
            labelOf: (v) => v,
            onSelected: (v) => setState(() => _period = v),
          ),
          _gap,
          Wrap(
            spacing: EpSpacing.sm,
            runSpacing: EpSpacing.sm,
            children: [
              EpBadge.category('Arts & Theatre'),
              EpBadge.category('Nightlife & Parties'),
              EpBadge.price(context, MoneyFormatter.from(2000, settings.state.currency)),
              EpBadge.recurrence(context, 'Every Sun'),
              EpBadge.concluded(context),
              EpBadge.verified(context),
              EpBadge.founding(context),
              EpBadge.photoCount(context, 1),
              EpValuePill(label: settings.state.currency.code),
            ],
          ),
          _gap,
          EpPrimaryButton(
            label: 'Get Tickets',
            leadingIcon: LucideIcons.ticket,
            expanded: true,
            onPressed: () {},
          ),
          const SizedBox(height: EpSpacing.lg),
          Center(
            child: EpPrimaryButton(
              label: 'View All Events',
              trailingIcon: LucideIcons.arrowRight,
              elevated: true,
              onPressed: () {},
            ),
          ),
          const SizedBox(height: EpSpacing.lg),
          Center(
            child: EpCircleIconButton(icon: LucideIcons.x, semanticLabel: 'Close', onPressed: () {}),
          ),
          _gap,
          EpSurfaceCard(
            padding: const EdgeInsets.all(EpSpacing.xl),
            radius: EpRadius.xlAll,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EpIconTile(icon: LucideIcons.users, background: c.primarySoft, foreground: c.primary),
                const SizedBox(width: EpSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Community', style: context.text.headline),
                      const SizedBox(height: EpSpacing.xs),
                      Text(
                        'Discuss events, share feedback, and connect with promoters and attendees',
                        style: context.text.body,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _gap,
          Row(
            children: [
              const EpAvatarRing(initials: 'AY', size: 68, ringWidth: 3),
              const SizedBox(width: EpSpacing.lg),
              const EpAvatarRing(initials: 'WE'),
              const SizedBox(width: EpSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('31/272 tickets', style: context.text.caption.copyWith(color: c.textPrimary)),
                    const SizedBox(height: EpSpacing.xs),
                    const EpProgressBar(value: 31 / 272),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.name, required this.color});

  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      child: Column(
        children: [
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: EpRadius.smAll,
              border: Border.all(color: context.colors.border),
            ),
          ),
          const SizedBox(height: EpSpacing.xs),
          Text(name, style: context.text.micro, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
