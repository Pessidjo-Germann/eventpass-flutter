import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/blocs/settings/settings_cubit.dart';
import 'package:eventpass_poc/core/formatting/date_formatter.dart';
import 'package:eventpass_poc/core/formatting/money_formatter.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/core/widgets/ep_quantity_stepper.dart';
import 'package:eventpass_poc/data/models/currency.dart';
import 'package:eventpass_poc/ui/widgets/discover/event_poster.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  Future<void> _confirm(BuildContext context) async {
    final cart = context.read<CartCubit>();
    final ok = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(EpRadius.xl)),
      ),
      builder: (sheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(EpSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Demo checkout', style: sheet.text.sectionTitle),
              const SizedBox(height: EpSpacing.sm),
              Text(
                'This is an independent demo. No payment will be taken and the tickets are not valid for entry.',
                style: sheet.text.body,
              ),
              const SizedBox(height: EpSpacing.xl),
              EpPrimaryButton(
                label: 'Confirm purchase',
                expanded: true,
                onPressed: () => Navigator.of(sheet).pop(true),
              ),
            ],
          ),
        ),
      ),
    );
    if (ok ?? false) await cart.checkout();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final currency = context.select<SettingsCubit, Currency>((s) => s.state.currency);
    String money(num jmd) => MoneyFormatter.format(currency.fromJmd(jmd), currency);
    return BlocConsumer<CartCubit, CartState>(
      listenWhen: (a, b) => a.status != b.status && b.status == CheckoutStatus.success,
      listener: (context, _) {
        context.read<CartCubit>().acknowledgeCheckout();
        unawaited(context.router.replace(const TicketsRoute()));
      },
      builder: (context, state) {
        return Scaffold(
          appBar: const SubPageHeader(showCart: false),
          bottomNavigationBar: state.isEmpty
              ? null
              : DecoratedBox(
                  decoration: BoxDecoration(
                    color: c.surface,
                    border: Border(top: BorderSide(color: c.divider)),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.all(EpSpacing.lg),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Text('Total', style: context.text.title),
                              const Spacer(),
                              Text(money(state.total), style: context.text.sectionTitle),
                            ],
                          ),
                          const SizedBox(height: EpSpacing.md),
                          if (state.status == CheckoutStatus.processing)
                            const SizedBox(
                              height: EpSizes.buttonHeight,
                              child: Center(child: CircularProgressIndicator()),
                            )
                          else
                            EpPrimaryButton(
                              label: 'Checkout',
                              leadingIcon: LucideIcons.lock,
                              expanded: true,
                              onPressed: () => unawaited(_confirm(context)),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
          body: ListView(
            padding: const EdgeInsets.all(EpSpacing.page),
            children: [
              EpSectionHeader(
                title: 'Your Cart',
                icon: LucideIcons.shoppingCart,
                actionLabel: state.tickets.isEmpty ? null : 'My tickets',
                onAction: () => unawaited(context.router.push(const TicketsRoute())),
              ),
              const SizedBox(height: EpSpacing.lg),
              if (state.isEmpty)
                EpSurfaceCard(
                  padding: const EdgeInsets.symmetric(vertical: EpSpacing.xxxl, horizontal: EpSpacing.xl),
                  child: Column(
                    children: [
                      EpIconTile(icon: LucideIcons.ticket, background: c.primarySoft, foreground: c.primary),
                      const SizedBox(height: EpSpacing.md),
                      Text('Your cart is empty', style: context.text.title),
                      const SizedBox(height: EpSpacing.xs),
                      Text('Find an event and add tickets to get started.', style: context.text.body),
                    ],
                  ),
                )
              else
                for (final line in state.lines) ...[
                  EpSurfaceCard(
                    padding: const EdgeInsets.all(EpSpacing.md),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: EpRadius.mdAll,
                          child: SizedBox.square(
                            dimension: 72,
                            child: EventPoster(event: line.event, titleSize: 0),
                          ),
                        ),
                        const SizedBox(width: EpSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                line.event.title,
                                style: context.text.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                EventDateFormatter.range(line.event.start, line.event.end),
                                style: context.text.caption,
                              ),
                              const SizedBox(height: EpSpacing.xs),
                              Text(
                                '${line.tier.name} · ${money(line.tier.price)}',
                                style: context.text.caption.copyWith(color: c.textPrimary),
                              ),
                              const SizedBox(height: EpSpacing.sm),
                              Row(
                                children: [
                                  EpQuantityStepper(
                                    value: line.quantity,
                                    label: '${line.tier.name} tickets',
                                    onChanged: (q) => context.read<CartCubit>().setQuantity(line.key, q),
                                  ),
                                  const Spacer(),
                                  Text(money(line.total), style: context.text.title),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: EpSpacing.md),
                ],
            ],
          ),
        );
      },
    );
  }
}
