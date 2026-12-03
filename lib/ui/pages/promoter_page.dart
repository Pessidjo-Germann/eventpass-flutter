import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_badge.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:eventpass_poc/ui/widgets/catalog_scope.dart';
import 'package:eventpass_poc/ui/widgets/discover/event_card.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class PromoterPage extends StatelessWidget {
  const PromoterPage({required this.promoter, super.key});

  final Promoter promoter;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      appBar: const SubPageHeader(),
      body: CatalogScope(
        builder: (context, state) {
          final upcoming = state.upcomingBy(promoter);
          final past = state.pastBy(promoter);
          void open(Event e, {bool isPast = false}) =>
              unawaited(context.router.push(EventDetailRoute(event: e, isPast: isPast)));
          return ListView(
            padding: const EdgeInsets.all(EpSpacing.page),
            children: [
              EpSurfaceCard(
                padding: const EdgeInsets.all(EpSpacing.xl),
                radius: EpRadius.xlAll,
                child: Column(
                  children: [
                    EpAvatarRing(initials: promoter.initials, size: 104, ringWidth: 3),
                    const SizedBox(height: EpSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(child: Text(promoter.name, style: context.text.headline)),
                        if (promoter.verified) ...[
                          const SizedBox(width: EpSpacing.xs),
                          Icon(LucideIcons.badgeCheck, size: 20, color: c.primary),
                        ],
                      ],
                    ),
                    Text('@${promoter.handle}', style: context.text.caption.copyWith(color: c.primary)),
                    if (promoter.bio != null) ...[
                      const SizedBox(height: EpSpacing.sm),
                      Text(promoter.bio!, style: context.text.body, textAlign: TextAlign.center),
                    ],
                    const SizedBox(height: EpSpacing.md),
                    if (promoter.verified) EpBadge.verified(context),
                    const SizedBox(height: EpSpacing.lg),
                    Row(
                      children: [
                        _Stat(value: '${upcoming.length}', label: 'Upcoming'),
                        _Stat(value: '${past.length}', label: 'Past events'),
                        _Stat(value: '${upcoming.length + past.length}', label: 'Total'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: EpSpacing.section),
              EpSectionHeader(
                title: 'Upcoming Events',
                icon: LucideIcons.calendarDays,
                trailingText: '${upcoming.length} events',
              ),
              const SizedBox(height: EpSpacing.lg),
              if (upcoming.isEmpty)
                Text('No upcoming events right now.', style: context.text.body)
              else
                for (final e in upcoming) ...[
                  SizedBox(
                    height: EventCard.upcomingHeight,
                    child: EventCard(event: e, cardWidth: double.infinity, onTap: () => open(e)),
                  ),
                  const SizedBox(height: EpSpacing.lg),
                ],
              if (past.isNotEmpty) ...[
                const SizedBox(height: EpSpacing.lg),
                const EpSectionHeader(title: 'Past Events', icon: LucideIcons.history),
                const SizedBox(height: EpSpacing.lg),
                for (final e in past) ...[
                  SizedBox(
                    height: EventCard.pastHeight,
                    child: EventCard(
                      event: e,
                      past: true,
                      cardWidth: double.infinity,
                      onTap: () => open(e, isPast: true),
                    ),
                  ),
                  const SizedBox(height: EpSpacing.lg),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: context.text.headline.copyWith(color: context.colors.primary)),
          Text(label, style: context.text.caption),
        ],
      ),
    );
  }
}
