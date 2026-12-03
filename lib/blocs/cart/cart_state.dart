part of 'cart_cubit.dart';

enum CheckoutStatus { idle, processing, success }

class CartLine extends Equatable {
  const CartLine({required this.event, required this.tier, required this.quantity});

  final Event event;
  final TicketTier tier;
  final int quantity;

  String get key => tier.id;

  int get total => tier.price * quantity;

  CartLine withQuantity(int value) => CartLine(event: event, tier: tier, quantity: value);

  @override
  List<Object?> get props => [event, tier, quantity];
}

class CartState extends Equatable {
  const CartState({this.lines = const [], this.tickets = const [], this.status = CheckoutStatus.idle});

  final List<CartLine> lines;
  final List<PurchasedTicket> tickets;
  final CheckoutStatus status;

  int get itemCount => lines.fold(0, (sum, l) => sum + l.quantity);

  int get total => lines.fold(0, (sum, l) => sum + l.total);

  bool get isEmpty => lines.isEmpty;

  CartState copyWith({List<CartLine>? lines, List<PurchasedTicket>? tickets, CheckoutStatus? status}) {
    return CartState(
      lines: lines ?? this.lines,
      tickets: tickets ?? this.tickets,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [lines, tickets, status];
}
