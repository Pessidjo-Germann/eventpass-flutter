import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/data/models/purchased_ticket.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
import 'package:eventpass_poc/ui/widgets/tickets/ticket_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tickets = context.select<CartCubit, List<PurchasedTicket>>((c) => c.state.tickets);
    final c = context.colors;
    return Scaffold(
      appBar: const SubPageHeader(),
      body: ListView(
        padding: const EdgeInsets.all(EpSpacing.page),
        children: [
          EpSectionHeader(
            title: 'My Tickets',
            icon: LucideIcons.ticket,
            trailingText: tickets.isEmpty ? null : '${tickets.length} tickets',
          ),
          const SizedBox(height: EpSpacing.lg),
          if (tickets.isEmpty)
            EpSurfaceCard(
              padding: const EdgeInsets.symmetric(vertical: EpSpacing.xxxl, horizontal: EpSpacing.xl),
              child: Column(
                children: [
                  EpIconTile(icon: LucideIcons.ticket, background: c.primarySoft, foreground: c.primary),
                  const SizedBox(height: EpSpacing.md),
                  Text('No tickets yet', style: context.text.title),
                ],
              ),
            )
          else
            for (final ticket in tickets) ...[
              TicketCard(ticket: ticket),
              const SizedBox(height: EpSpacing.lg),
            ],
        ],
      ),
    );
  }
}
