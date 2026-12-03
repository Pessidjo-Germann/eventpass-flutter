import 'package:bloc_test/bloc_test.dart';
import 'package:eventpass_poc/blocs/discover/discover_bloc.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:eventpass_poc/data/repositories/event_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements EventRepository {}

final now = DateTime(2026, 12, 3, 10);

Event _event(
  String id, {
  required int inDays,
  String category = 'Concerts',
  bool featured = false,
  int listedDaysAgo = 30,
  String title = 'Event',
}) {
  final start = now.add(Duration(days: inDays));
  return Event(
    id: id,
    title: '$title $id',
    category: category,
    venue: 'Venue',
    town: 'Kingston',
    start: start,
    end: start.add(const Duration(hours: 4)),
    priceFrom: 1000,
    organizer: 'Org',
    organizerVerified: true,
    featured: featured,
    listedAt: now.subtract(Duration(days: listedDaysAgo)),
  );
}

final List<Event> events = [
  _event('a', inDays: 2, category: 'Arts & Theatre', featured: true),
  _event('b', inDays: 10, title: 'Jazz'),
  _event('c', inDays: 40, listedDaysAgo: 1),
  _event('past', inDays: -5),
];

const promoters = [Promoter(id: 'p', name: 'Blue Reef', handle: 'blue', verified: true)];

void main() {
  late _MockRepository repository;

  setUp(() {
    repository = _MockRepository();
    when(() => repository.fetchEvents()).thenAnswer((_) async => events);
    when(() => repository.fetchFeaturedPromoters()).thenAnswer((_) async => promoters);
  });

  DiscoverBloc build() =>
      DiscoverBloc(repository: repository, clock: () => now, searchDebounce: Duration.zero);

  blocTest<DiscoverBloc, DiscoverState>(
    'loads events and promoters',
    build: build,
    act: (b) => b.add(const DiscoverStarted()),
    expect: () => [
      isA<DiscoverState>().having((s) => s.status, 'status', DiscoverStatus.loading),
      isA<DiscoverState>()
          .having((s) => s.status, 'status', DiscoverStatus.success)
          .having((s) => s.upcomingEvents.map((e) => e.id), 'upcoming', ['a', 'b', 'c'])
          .having((s) => s.pastEvents.map((e) => e.id), 'past', ['past'])
          .having((s) => s.promoters, 'promoters', promoters),
    ],
  );

  blocTest<DiscoverBloc, DiscoverState>(
    'emits failure when the repository throws',
    setUp: () => when(() => repository.fetchEvents()).thenThrow(Exception('offline')),
    build: build,
    act: (b) => b.add(const DiscoverStarted()),
    expect: () => [
      isA<DiscoverState>().having((s) => s.status, 'status', DiscoverStatus.loading),
      isA<DiscoverState>().having((s) => s.status, 'status', DiscoverStatus.failure),
    ],
  );

  group('filters', () {
    DiscoverState loaded() => DiscoverState(now: now, status: DiscoverStatus.success, events: events);

    blocTest<DiscoverBloc, DiscoverState>(
      'search matches title, ignoring case',
      build: build,
      seed: loaded,
      act: (b) => b.add(const DiscoverQueryChanged('  jazz ')),
      wait: const Duration(milliseconds: 10),
      verify: (b) => expect(b.state.upcomingEvents.map((e) => e.id), ['b']),
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'category narrows the list',
      build: build,
      seed: loaded,
      act: (b) => b.add(const DiscoverCategoryChanged('Arts & Theatre')),
      verify: (b) => expect(b.state.upcomingEvents.map((e) => e.id), ['a']),
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'featured chip keeps featured events',
      build: build,
      seed: loaded,
      act: (b) => b.add(const DiscoverFilterChanged(DiscoverFilter.featured)),
      verify: (b) => expect(b.state.upcomingEvents.map((e) => e.id), ['a']),
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'this month keeps events starting in December',
      build: build,
      seed: loaded,
      act: (b) => b.add(const DiscoverFilterChanged(DiscoverFilter.thisMonth)),
      verify: (b) => expect(b.state.upcomingEvents.map((e) => e.id), ['a', 'b']),
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'just listed keeps recently listed events',
      build: build,
      seed: loaded,
      act: (b) => b.add(const DiscoverFilterChanged(DiscoverFilter.justListed)),
      verify: (b) => expect(b.state.upcomingEvents.map((e) => e.id), ['c']),
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'date keeps events on that day',
      build: build,
      seed: loaded,
      act: (b) => b.add(DiscoverDateChanged(now.add(const Duration(days: 10)))),
      verify: (b) => expect(b.state.upcomingEvents.map((e) => e.id), ['b']),
    );

    blocTest<DiscoverBloc, DiscoverState>(
      'reset clears every filter',
      build: build,
      seed: () => loaded().copyWith(
        query: 'x',
        category: 'Concerts',
        filter: () => DiscoverFilter.featured,
        date: () => now,
      ),
      act: (b) => b.add(const DiscoverFiltersReset()),
      verify: (b) {
        expect(b.state.hasActiveFilters, isFalse);
        expect(b.state.upcomingEvents, hasLength(3));
      },
    );
  });

  blocTest<DiscoverBloc, DiscoverState>(
    'tapping the active chip again clears it',
    build: build,
    seed: () => DiscoverState(
      now: now,
      status: DiscoverStatus.success,
      events: events,
      filter: DiscoverFilter.featured,
    ),
    act: (b) => b.add(const DiscoverFilterChanged(DiscoverFilter.featured)),
    verify: (b) => expect(b.state.filter, isNull),
  );

  test('categories are unique, sorted and start with the catch-all', () {
    final state = DiscoverState(now: now, events: events);
    expect(state.categories, ['All categories', 'Arts & Theatre', 'Concerts']);
  });
}
