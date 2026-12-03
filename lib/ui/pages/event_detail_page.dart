import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/blocs/settings/settings_cubit.dart';
import 'package:eventpass_poc/core/formatting/date_formatter.dart';
import 'package:eventpass_poc/core/formatting/money_formatter.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_badge.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/core/widgets/ep_quantity_stepper.dart';
import 'package:eventpass_poc/data/models/currency.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/ticket_tier.dart';
import 'package:eventpass_poc/ui/widgets/discover/event_poster.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class EventDetailPage extends StatefulWidget {
  const EventDetailPage({required this.event, this.isPast = false, super.key});

  final Event event;
  final bool isPast;

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  final Map<String, int> _quantities = {};

  Event get _event => widget.event;

  int get _selectedCount => _quantities.values.fold(0, (a, b) => a + b);

  int get _selectedTotal => _event.tiers.fold(0, (sum, t) => sum + t.price * (_quantities[t.id] ?? 0));

  void _addToCart() {
    final cart = context.read<CartCubit>();
    for (final tier in _event.tiers) {
      cart.add(_event, tier, _quantities[tier.id] ?? 0);
    }
    setState(_quantities.clear);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Tickets added to your cart.'),
          action: SnackBarAction(
            label: 'View cart',
            onPressed: () => unawaited(context.router.push(const CartRoute())),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final currency = context.select<SettingsCubit, Currency>((s) => s.state.currency);
    String money(num jmd) => MoneyFormatter.format(currency.fromJmd(jmd), currency);
    return Scaffold(
      appBar: const SubPageHeader(),
      bottomNavigationBar: widget.isPast
          ? null
          : _CheckoutBar(
              label: _selectedCount == 0
                  ? 'Select tickets'
                  : '$_selectedCount selected · ${money(_selectedTotal)}',
              onAdd: _selectedCount == 0 ? null : _addToCart,
            ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(EpSpacing.page, EpSpacing.lg, EpSpacing.page, EpSpacing.section),
        children: [
          ClipRRect(
            borderRadius: EpRadius.lgAll,
            child: AspectRatio(
              aspectRatio: 1,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  EventPoster(event: _event, titleSize: 44, topInset: 30),
                  Positioned(top: EpSpacing.md, left: EpSpacing.md, child: EpBadge.category(_event.category)),
                  if (widget.isPast)
                    Positioned(bottom: EpSpacing.md, left: EpSpacing.md, child: EpBadge.concluded(context))
                  else if (_event.recurrence != null)
                    Positioned(
                      bottom: EpSpacing.md,
                      left: EpSpacing.md,
                      child: EpBadge.recurrence(context, _event.recurrence!),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: EpSpacing.xl),
          Text(_event.title, style: context.text.headline.copyWith(fontSize: 26)),
          const SizedBox(height: EpSpacing.md),
          _InfoLine(
            icon: LucideIcons.calendar,
            text: widget.isPast
                ? EventDateFormatter.single(_event.start)
                : EventDateFormatter.range(_event.start, _event.end),
          ),
          _InfoLine(icon: LucideIcons.mapPin, text: _event.location),
          _InfoLine(
            icon: _event.organizerVerified ? LucideIcons.badgeCheck : LucideIcons.user,
            text: 'Hosted by ${_event.organizer}',
            iconColor: _event.organizerVerified ? c.success : null,
          ),
          if (!widget.isPast && _event.showsTicketProgress) ...[
            const SizedBox(height: EpSpacing.md),
            Text(
              '${_event.ticketsSold}/${_event.capacity} tickets sold',
              style: context.text.caption.copyWith(color: c.textPrimary, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: EpSpacing.xs),
            EpProgressBar(value: _event.soldRatio),
          ],
          const SizedBox(height: EpSpacing.xxl),
          const EpSectionHeader(title: 'About this event', icon: LucideIcons.info),
          const SizedBox(height: EpSpacing.md),
          Text(_event.description, style: context.text.body),
          const SizedBox(height: EpSpacing.xxl),
          const EpSectionHeader(title: 'Tickets', icon: LucideIcons.ticket),
          const SizedBox(height: EpSpacing.md),
          if (widget.isPast)
            EpSurfaceCard(
              child: Text('This event has concluded. Ticket sales are closed.', style: context.text.body),
            )
          else
            for (final tier in _event.tiers) ...[
              _TierCard(
                tier: tier,
                price: money(tier.price),
                quantity: _quantities[tier.id] ?? 0,
                onChanged: (q) => setState(() => _quantities[tier.id] = q),
              ),
              const SizedBox(height: EpSpacing.md),
            ],
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.text, this.iconColor});

  final IconData icon;
  final String text;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: EpSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: iconColor ?? context.colors.textSecondary),
          const SizedBox(width: EpSpacing.sm),
          Expanded(child: Text(text, style: context.text.body.copyWith(fontSize: 15))),
        ],
      ),
    );
  }
}

class _TierCard extends StatelessWidget {
  const _TierCard({required this.tier, required this.price, required this.quantity, required this.onChanged});

  final TicketTier tier;
  final String price;
  final int quantity;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return EpSurfaceCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tier.name, style: context.text.title),
                const SizedBox(height: EpSpacing.xxs),
                Text(tier.description, style: context.text.caption),
                const SizedBox(height: EpSpacing.sm),
                Text(price, style: context.text.title.copyWith(color: c.primary)),
              ],
            ),
          ),
          EpQuantityStepper(
            value: quantity,
            label: '${tier.name} tickets',
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _CheckoutBar extends StatelessWidget {
  const _CheckoutBar({required this.label, required this.onAdd});

  final String label;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.divider)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(EpSpacing.lg),
          child: Row(
            children: [
              Expanded(child: Text(label, style: context.text.label)),
              EpPrimaryButton(label: 'Add to Cart', leadingIcon: LucideIcons.shoppingCart, onPressed: onAdd),
            ],
          ),
        ),
      ),
    );
  }
}
