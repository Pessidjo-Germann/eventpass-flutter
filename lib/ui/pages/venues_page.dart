import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/core/formatting/date_formatter.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/ui/widgets/catalog_scope.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class VenuesPage extends StatelessWidget {
  const VenuesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      appBar: const SubPageHeader(),
      body: CatalogScope(
        builder: (context, state) {
          final venues = state.venues;
          return ListView.separated(
            padding: const EdgeInsets.all(EpSpacing.page),
            itemCount: venues.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: EpSpacing.md),
            itemBuilder: (context, i) {
              if (i == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: EpSpacing.sm),
                  child: EpSectionHeader(
                    title: 'Venues',
                    icon: LucideIcons.mapPin,
                    trailingText: '${venues.length} venues',
                  ),
                );
              }
              final venue = venues[i - 1];
              return EpSurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        EpIconTile(
                          icon: LucideIcons.building2,
                          background: c.primarySoft,
                          foreground: c.primary,
                        ),
                        const SizedBox(width: EpSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(venue.name, style: context.text.title),
                              Text(venue.town, style: context.text.caption),
                            ],
                          ),
                        ),
                        Text(
                          '${venue.events.length} ${venue.events.length == 1 ? 'event' : 'events'}',
                          style: context.text.caption,
                        ),
                      ],
                    ),
                    const SizedBox(height: EpSpacing.md),
                    for (final e in venue.events)
                      InkWell(
                        borderRadius: EpRadius.smAll,
                        onTap: () => unawaited(
                          context.router.push(EventDetailRoute(event: e, isPast: e.isPastAt(state.now))),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: EpSpacing.xs),
                          child: Row(
                            children: [
                              Icon(LucideIcons.calendar, size: 14, color: c.textSecondary),
                              const SizedBox(width: EpSpacing.sm),
                              Expanded(
                                child: Text(
                                  e.title,
                                  style: context.text.body.copyWith(color: c.textPrimary),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(EventDateFormatter.shortDay(e.start), style: context.text.caption),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
