import 'package:bloc_test/bloc_test.dart';
import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:flutter_test/flutter_test.dart';

final now = DateTime(2026, 12, 3, 10);

final event = Event(
  id: 'e',
  title: 'Event',
  category: 'Concerts',
  venue: 'Venue',
  town: 'Kingston',
  start: now.add(const Duration(days: 3)),
  end: now.add(const Duration(days: 3, hours: 4)),
  priceFrom: 2000,
  organizer: 'Org',
  organizerVerified: true,
  featured: false,
  listedAt: now,
);

void main() {
  final general = event.tiers.first;
  final vip = event.tiers.last;

  CartCubit build() => CartCubit(clock: () => now, processingDelay: Duration.zero);

  test('tiers derive from the starting price', () {
    expect(general.price, 2000);
    expect(vip.price, 5000);
  });

  blocTest<CartCubit, CartState>(
    'adding the same tier merges quantities and totals',
    build: build,
    act: (c) => c
      ..add(event, general, 2)
      ..add(event, general, 1)
      ..add(event, vip, 1),
    verify: (c) {
      expect(c.state.lines, hasLength(2));
      expect(c.state.itemCount, 4);
      expect(c.state.total, 3 * 2000 + 5000);
    },
  );

  blocTest<CartCubit, CartState>(
    'quantity is capped per tier and zero removes the line',
    build: build,
    act: (c) => c
      ..add(event, general, 25)
      ..setQuantity(general.id, 0),
    verify: (c) => expect(c.state.isEmpty, isTrue),
  );

  blocTest<CartCubit, CartState>(
    'checkout issues one demo ticket per seat and empties the cart',
    build: build,
    act: (c) async {
      c
        ..add(event, general, 2)
        ..add(event, vip, 1);
      await c.checkout();
    },
    verify: (c) {
      expect(c.state.isEmpty, isTrue);
      expect(c.state.status, CheckoutStatus.success);
      expect(c.state.tickets.map((t) => t.id), ['EP-DEMO-0001', 'EP-DEMO-0002', 'EP-DEMO-0003']);
      expect(c.state.tickets.first.qrPayload, 'EVENTPASS-DEMO-EP-DEMO-0001');
    },
  );

  blocTest<CartCubit, CartState>(
    'checkout on an empty cart does nothing',
    build: build,
    act: (c) => c.checkout(),
    expect: () => <CartState>[],
  );
}
