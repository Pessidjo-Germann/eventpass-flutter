import 'package:bloc_test/bloc_test.dart';
import 'package:eventpass_poc/blocs/catalog/catalog_cubit.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:eventpass_poc/data/repositories/event_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _Repo extends Mock implements EventRepository {}

final now = DateTime(2026, 12, 3, 10);

Event _event(String id, String organizer, int dayOffset, {String venue = 'Hall'}) => Event(
  id: id,
  title: id,
  category: 'Concerts',
  venue: venue,
  town: 'Kingston',
  start: now.add(Duration(days: dayOffset)),
  end: now.add(Duration(days: dayOffset, hours: 3)),
  priceFrom: 1000,
  organizer: organizer,
  organizerVerified: true,
  featured: false,
  listedAt: now,
);

void main() {
  const alpha = Promoter(id: 'a', name: 'Alpha', handle: 'alpha', verified: true);
  final events = [
    _event('a-next', 'Alpha', 2),
    _event('a-later', 'Alpha', 9, venue: 'Arena'),
    _event('a-past', 'Alpha', -5),
    _event('b-next', 'Beta', 1),
  ];

  late _Repo repo;

  setUp(() {
    repo = _Repo();
    when(repo.fetchFeaturedPromoters).thenAnswer((_) async => [alpha]);
    when(repo.fetchEvents).thenAnswer((_) async => events);
  });

  blocTest<CatalogCubit, CatalogState>(
    'loads promoters and events, splits by promoter and groups venues',
    build: () => CatalogCubit(repo, clock: () => now),
    act: (c) => c.load(),
    verify: (c) {
      final s = c.state;
      expect(s.status, CatalogStatus.success);
      expect(s.upcomingBy(alpha).map((e) => e.id), ['a-next', 'a-later']);
      expect(s.pastBy(alpha).map((e) => e.id), ['a-past']);
      expect(s.venues.map((v) => '${v.name}:${v.events.length}'), ['Arena:1', 'Hall:3']);
    },
  );

  blocTest<CatalogCubit, CatalogState>(
    'reports failure when the repository throws',
    setUp: () => when(repo.fetchEvents).thenThrow(Exception('offline')),
    build: () => CatalogCubit(repo, clock: () => now),
    act: (c) => c.load(),
    verify: (c) => expect(c.state.status, CatalogStatus.failure),
  );
}
