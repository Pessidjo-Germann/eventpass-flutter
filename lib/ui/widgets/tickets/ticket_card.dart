import 'package:eventpass_poc/core/formatting/date_formatter.dart';
import 'package:eventpass_poc/core/theme/app_colors.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/data/models/purchased_ticket.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class TicketCard extends StatelessWidget {
  const TicketCard({required this.ticket, super.key});

  final PurchasedTicket ticket;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final accent = CategoryColors.of(ticket.event.category);
    return EpSurfaceCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(EpSpacing.lg),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [accent, Color.lerp(accent, Colors.black, 0.45)!]),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ticket.event.title,
                  style: context.text.cardTitle.copyWith(color: Colors.white),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: EpSpacing.xs),
                Text(
                  EventDateFormatter.range(ticket.event.start, ticket.event.end),
                  style: context.text.caption.copyWith(color: Colors.white70),
                ),
                Text(ticket.event.location, style: context.text.caption.copyWith(color: Colors.white70)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(EpSpacing.lg),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(EpSpacing.sm),
                  decoration: const BoxDecoration(color: Colors.white, borderRadius: EpRadius.mdAll),
                  child: QrImageView(
                    data: ticket.qrPayload,
                    size: 120,
                    padding: EdgeInsets.zero,
                    semanticsLabel: 'Demo QR code for ticket ${ticket.id}',
                  ),
                ),
                const SizedBox(width: EpSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ticket.tier.name, style: context.text.title),
                      const SizedBox(height: EpSpacing.xs),
                      Text(
                        ticket.id,
                        style: context.text.caption.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(height: EpSpacing.md),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: EpSpacing.sm, vertical: EpSpacing.xs),
                        decoration: BoxDecoration(color: c.warningSoft, borderRadius: EpRadius.smAll),
                        child: Text(
                          'DEMO — not valid for entry',
                          style: context.text.caption.copyWith(color: c.warning, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
