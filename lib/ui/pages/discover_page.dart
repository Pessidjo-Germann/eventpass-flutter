import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/di/injection.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/discover/discover_bloc.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:eventpass_poc/core/widgets/ep_chips.dart';
import 'package:eventpass_poc/core/widgets/ep_inputs.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/ui/widgets/discover/event_card.dart';
import 'package:eventpass_poc/ui/widgets/discover/hero_carousel.dart';
import 'package:eventpass_poc/ui/widgets/discover/horizontal_carousel.dart';
import 'package:eventpass_poc/ui/widgets/discover/promoter_card.dart';
import 'package:eventpass_poc/ui/widgets/drawer/menu_destination.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DiscoverBloc>()..add(const DiscoverStarted()),
      child: const DiscoverView(),
    );
  }
}

class DiscoverView extends StatefulWidget {
  const DiscoverView({super.key});

  @override
  State<DiscoverView> createState() => _DiscoverViewState();
}

class _DiscoverViewState extends State<DiscoverView> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _notify(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openEvent(Event event) {
    final now = context.read<DiscoverBloc>().state.now;
    unawaited(context.router.push(EventDetailRoute(event: event, isPast: event.isPastAt(now))));
  }

  Future<void> _pickDate(DiscoverBloc bloc) async {
    final now = bloc.state.now;
    final picked = await showDatePicker(
      context: context,
      initialDate: bloc.state.date ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) bloc.add(DiscoverDateChanged(picked));
  }

  void _reset(DiscoverBloc bloc) {
    _search.clear();
    bloc.add(const DiscoverFiltersReset());
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DiscoverBloc>();
    return BlocBuilder<DiscoverBloc, DiscoverState>(
      builder: (context, state) {
        final upcoming = state.upcomingEvents;
        return RefreshIndicator(
          color: context.colors.primary,
          onRefresh: () async => bloc.add(const DiscoverStarted()),
          child: ListView(
            padding: const EdgeInsets.only(top: EpSpacing.xxxl, bottom: EpSpacing.section),
            children: [
              const _Hero(),
              const SizedBox(height: EpSpacing.xxl),
              if (state.featuredEvents.isNotEmpty) ...[
                HeroCarousel(events: state.featuredEvents, onTap: _openEvent),
                const SizedBox(height: EpSpacing.section),
              ],
              _pad(
                EpSearchBar(
                  controller: _search,
                  onChanged: (q) => bloc.add(DiscoverQueryChanged(q)),
                  onLocationTap: () => _notify('Location-based search is not available in this demo.'),
                  onCalendarTap: () => unawaited(_pickDate(bloc)),
                ),
              ),
              const SizedBox(height: EpSpacing.md),
              Center(
                child: FractionallySizedBox(
                  widthFactor: 0.7,
                  child: EpDropdownField<String>(
                    value: state.category,
                    items: state.categories,
                    labelOf: (v) => v,
                    onChanged: (v) => bloc.add(DiscoverCategoryChanged(v)),
                  ),
                ),
              ),
              const SizedBox(height: EpSpacing.xl),
              EpChipGroup<DiscoverFilter>(
                values: DiscoverFilter.values,
                selected: state.filter,
                labelOf: (f) => f.label,
                onSelected: (f) => bloc.add(DiscoverFilterChanged(f)),
                padding: const EdgeInsets.symmetric(horizontal: EpSpacing.page),
              ),
              if (state.date != null) ...[
                const SizedBox(height: EpSpacing.md),
                _pad(
                  Align(
                    alignment: Alignment.centerLeft,
                    child: _DatePill(
                      date: state.date!,
                      onClear: () => bloc.add(const DiscoverDateChanged(null)),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: EpSpacing.section),
              _pad(
                EpSectionHeader(
                  title: 'Upcoming Events',
                  icon: LucideIcons.calendarDays,
                  trailingText: state.status == DiscoverStatus.success ? _count(upcoming.length) : null,
                ),
              ),
              const SizedBox(height: EpSpacing.lg),
              switch (state.status) {
                DiscoverStatus.initial || DiscoverStatus.loading => const _CarouselSkeleton(),
                DiscoverStatus.failure => _pad(
                  _Message(
                    icon: LucideIcons.wifiOff,
                    title: 'We could not load events',
                    actionLabel: 'Try again',
                    onAction: () => bloc.add(const DiscoverStarted()),
                  ),
                ),
                DiscoverStatus.success when upcoming.isEmpty => _pad(
                  _Message(
                    icon: LucideIcons.searchX,
                    title: 'No events match your filters',
                    actionLabel: 'Clear filters',
                    onAction: () => _reset(bloc),
                  ),
                ),
                DiscoverStatus.success => HorizontalCarousel(
                  height: EventCard.upcomingHeight,
                  itemCount: upcoming.length,
                  itemBuilder: (_, i) => EventCard(event: upcoming[i], onTap: () => _openEvent(upcoming[i])),
                ),
              },
              const SizedBox(height: EpSpacing.xxl),
              Center(
                child: EpPrimaryButton(
                  label: 'View All Events',
                  trailingIcon: LucideIcons.arrowRight,
                  elevated: true,
                  onPressed: () => unawaited(context.router.push(const AllEventsRoute())),
                ),
              ),
              if (state.promoters.isNotEmpty) ...[
                const SizedBox(height: EpSpacing.section + EpSpacing.lg),
                _pad(
                  EpSectionHeader(
                    title: 'Featured Promoters',
                    icon: LucideIcons.mic,
                    subtitle: 'Verified event organizers',
                    actionLabel: 'View all',
                    onAction: () =>
                        unawaited(context.router.push(InfoRoute(slug: MenuDestination.promoters.slug))),
                  ),
                ),
                const SizedBox(height: EpSpacing.lg),
                HorizontalCarousel(
                  height: PromoterCard.height,
                  itemCount: state.promoters.length,
                  itemBuilder: (_, i) => PromoterCard(
                    promoter: state.promoters[i],
                    onTap: () => _notify('Promoter profiles are coming soon.'),
                  ),
                ),
              ],
              if (state.pastEvents.isNotEmpty) ...[
                const SizedBox(height: EpSpacing.section + EpSpacing.lg),
                _pad(
                  EpSectionHeader(
                    title: 'Past Events',
                    icon: LucideIcons.history,
                    iconColor: context.colors.textPrimary,
                  ),
                ),
                const SizedBox(height: EpSpacing.lg),
                HorizontalCarousel(
                  height: EventCard.pastHeight,
                  itemCount: state.pastEvents.length,
                  itemBuilder: (_, i) => EventCard(
                    event: state.pastEvents[i],
                    past: true,
                    onTap: () => _openEvent(state.pastEvents[i]),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  static String _count(int n) => n == 1 ? '1 event found' : '$n events found';

  static Widget _pad(Widget child) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: EpSpacing.page),
    child: child,
  );
}

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: EpSpacing.xxl),
      child: Column(
        children: [
          Text('Your Ultimate Event\nExperience.', style: context.text.display, textAlign: TextAlign.center),
          const SizedBox(height: EpSpacing.lg),
          Text(
            'Tickets to the hottest parties, concerts, cultural, sports and other events — all in one place.',
            style: context.text.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DatePill extends StatelessWidget {
  const _DatePill({required this.date, required this.onClear});

  final DateTime date;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: c.primarySoft,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onClear,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: EpSpacing.md, vertical: EpSpacing.sm),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.calendarDays, size: 14, color: c.primary),
              const SizedBox(width: EpSpacing.sm),
              Text(
                DateFormat('EEE, MMM d', 'en_US').format(date),
                style: context.text.label.copyWith(color: c.primary),
              ),
              const SizedBox(width: EpSpacing.sm),
              Icon(LucideIcons.x, size: 14, color: c.primary, semanticLabel: 'Clear date'),
            ],
          ),
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return EpSurfaceCard(
      padding: const EdgeInsets.symmetric(vertical: EpSpacing.xxxl, horizontal: EpSpacing.xl),
      child: Column(
        children: [
          EpIconTile(icon: icon, background: c.primarySoft, foreground: c.primary),
          const SizedBox(height: EpSpacing.md),
          Text(title, style: context.text.title, textAlign: TextAlign.center),
          const SizedBox(height: EpSpacing.sm),
          TextButton(
            onPressed: onAction,
            child: Text(actionLabel, style: context.text.label.copyWith(color: c.primary)),
          ),
        ],
      ),
    );
  }
}

class _CarouselSkeleton extends StatelessWidget {
  const _CarouselSkeleton();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      label: 'Loading events',
      child: HorizontalCarousel(
        height: EventCard.upcomingHeight,
        itemCount: 2,
        itemBuilder: (_, _) => Container(
          width: EventCard.width,
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: EpRadius.lgAll,
            border: Border.all(color: c.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: EventCard.posterHeight,
                decoration: BoxDecoration(
                  color: c.border,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(EpRadius.lg)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(EpSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final w in [220.0, 180.0, 200.0]) ...[
                      Container(
                        width: w,
                        height: 14,
                        decoration: BoxDecoration(color: c.border, borderRadius: EpRadius.smAll),
                      ),
                      const SizedBox(height: EpSpacing.md),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
