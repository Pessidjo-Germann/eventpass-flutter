import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/di/injection.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/discover/discover_bloc.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/ui/widgets/discover/event_card.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class AllEventsPage extends StatelessWidget {
  const AllEventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DiscoverBloc>()..add(const DiscoverStarted()),
      child: Scaffold(
        appBar: const SubPageHeader(),
        body: BlocBuilder<DiscoverBloc, DiscoverState>(
          builder: (context, state) {
            final events = state.upcomingEvents;
            return ListView.separated(
              padding: const EdgeInsets.all(EpSpacing.page),
              itemCount: events.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: EpSpacing.lg),
              itemBuilder: (context, i) {
                if (i == 0) {
                  return EpSectionHeader(
                    title: 'All Events',
                    icon: LucideIcons.calendarDays,
                    trailingText: state.status == DiscoverStatus.success ? '${events.length} events' : null,
                  );
                }
                final event = events[i - 1];
                return SizedBox(
                  height: EventCard.upcomingHeight,
                  child: EventCard(
                    event: event,
                    cardWidth: double.infinity,
                    onTap: () => unawaited(context.router.push(EventDetailRoute(event: event))),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
