import 'package:eventpass_poc/blocs/settings/settings_cubit.dart';
import 'package:eventpass_poc/core/formatting/date_formatter.dart';
import 'package:eventpass_poc/core/formatting/money_formatter.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_badge.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/data/models/currency.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/ui/widgets/discover/event_poster.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class EventCard extends StatelessWidget {
  const EventCard({
    required this.event,
    required this.onTap,
    this.past = false,
    this.onGetTickets,
    this.cardWidth = width,
    super.key,
  });

  static const double width = 315;
  static const double posterHeight = 315;
  static const double upcomingHeight = 610;
  static const double pastHeight = 500;

  final Event event;
  final bool past;
  final VoidCallback onTap;
  final VoidCallback? onGetTickets;
  final double cardWidth;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final currency = context.select<SettingsCubit, Currency>((s) => s.state.currency);
    return SizedBox(
      width: cardWidth,
      child: EpSurfaceCard(
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: posterHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  EventPoster(event: event, topInset: 30),
                  Positioned(top: EpSpacing.md, left: EpSpacing.md, child: EpBadge.category(event.category)),
                  if (!past)
                    Positioned(
                      top: EpSpacing.md,
                      right: EpSpacing.md,
                      child: EpBadge.price(
                        context,
                        MoneyFormatter.from(currency.fromJmd(event.priceFrom), currency),
                      ),
                    ),
                  if (past)
                    Positioned(bottom: EpSpacing.md, left: EpSpacing.md, child: EpBadge.concluded(context))
                  else if (event.recurrence != null)
                    Positioned(
                      bottom: EpSpacing.md,
                      left: EpSpacing.md,
                      child: EpBadge.recurrence(context, event.recurrence!),
                    ),
                ],
              ),
            ),
            Divider(height: 1, color: c.border),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(EpSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: context.text.cardTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: EpSpacing.sm),
                    _MetaRow(
                      icon: LucideIcons.calendar,
                      text: past
                          ? EventDateFormatter.single(event.start)
                          : EventDateFormatter.range(event.start, event.end),
                    ),
                    const SizedBox(height: EpSpacing.xs),
                    _MetaRow(icon: LucideIcons.mapPin, text: event.location),
                    if (!past && event.showsTicketProgress) ...[
                      const SizedBox(height: EpSpacing.md),
                      Text(
                        '${event.ticketsSold}/${event.capacity} tickets',
                        style: context.text.caption.copyWith(
                          color: c.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: EpSpacing.xs),
                      EpProgressBar(value: event.soldRatio),
                    ],
                    const Spacer(),
                    if (!past) ...[
                      Align(
                        alignment: Alignment.centerRight,
                        child: _Organizer(name: event.organizer, verified: event.organizerVerified),
                      ),
                      const SizedBox(height: EpSpacing.md),
                      EpPrimaryButton(
                        label: 'Get Tickets',
                        leadingIcon: LucideIcons.ticket,
                        expanded: true,
                        onPressed: onGetTickets ?? onTap,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 16, color: context.colors.textSecondary),
        ),
        const SizedBox(width: EpSpacing.sm),
        Expanded(
          child: Text(text, style: context.text.body, maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}

class _Organizer extends StatelessWidget {
  const _Organizer({required this.name, required this.verified});

  final String name;
  final bool verified;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('by $name', style: context.text.caption),
        if (verified) ...[
          const SizedBox(width: EpSpacing.xs),
          Icon(LucideIcons.circleCheck, size: 13, color: context.colors.success),
        ],
      ],
    );
  }
}
