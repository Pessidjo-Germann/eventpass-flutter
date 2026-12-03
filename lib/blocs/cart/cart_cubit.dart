import 'package:equatable/equatable.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/purchased_ticket.dart';
import 'package:eventpass_poc/data/models/ticket_tier.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit({required DateTime Function() clock, this.processingDelay = const Duration(milliseconds: 900)})
    : _clock = clock,
      super(const CartState());

  static const maxPerTier = 10;

  final DateTime Function() _clock;
  final Duration processingDelay;
  int _sequence = 0;

  void add(Event event, TicketTier tier, int quantity) {
    if (quantity <= 0) return;
    final existing = state.lines.where((l) => l.key == tier.id).firstOrNull;
    final updated = (existing?.quantity ?? 0) + quantity;
    _setLine(CartLine(event: event, tier: tier, quantity: updated.clamp(1, maxPerTier)));
  }

  void setQuantity(String tierId, int quantity) {
    final line = state.lines.where((l) => l.key == tierId).firstOrNull;
    if (line == null) return;
    if (quantity <= 0) {
      remove(tierId);
      return;
    }
    _setLine(line.withQuantity(quantity.clamp(1, maxPerTier)));
  }

  void remove(String tierId) {
    emit(state.copyWith(lines: state.lines.where((l) => l.key != tierId).toList()));
  }

  Future<void> checkout() async {
    if (state.isEmpty || state.status == CheckoutStatus.processing) return;
    emit(state.copyWith(status: CheckoutStatus.processing));
    await Future<void>.delayed(processingDelay);
    final now = _clock();
    final issued = [
      for (final line in state.lines)
        for (var i = 0; i < line.quantity; i++)
          PurchasedTicket(
            id: 'EP-DEMO-${(++_sequence).toString().padLeft(4, '0')}',
            event: line.event,
            tier: line.tier,
            purchasedAt: now,
          ),
    ];
    emit(CartState(tickets: [...issued, ...state.tickets], status: CheckoutStatus.success));
  }

  void acknowledgeCheckout() {
    if (state.status == CheckoutStatus.success) emit(state.copyWith(status: CheckoutStatus.idle));
  }

  void _setLine(CartLine line) {
    final lines = [...state.lines];
    final index = lines.indexWhere((l) => l.key == line.key);
    if (index == -1) {
      lines.add(line);
    } else {
      lines[index] = line;
    }
    emit(state.copyWith(lines: lines));
  }
}
