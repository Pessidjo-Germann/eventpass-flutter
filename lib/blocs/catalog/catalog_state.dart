part of 'catalog_cubit.dart';

enum CatalogStatus { loading, success, failure }

class Venue extends Equatable {
  const Venue({required this.name, required this.town, required this.events});

  final String name;
  final String town;
  final List<Event> events;

  @override
  List<Object?> get props => [name, town, events];
}

class CatalogState extends Equatable {
  const CatalogState({
    required this.now,
    this.status = CatalogStatus.loading,
    this.promoters = const [],
    this.events = const [],
  });

  final DateTime now;
  final CatalogStatus status;
  final List<Promoter> promoters;
  final List<Event> events;

  List<Event> eventsBy(Promoter promoter) => events.where((e) => e.organizer == promoter.name).toList();

  List<Event> upcomingBy(Promoter promoter) =>
      eventsBy(promoter).where((e) => !e.isPastAt(now)).toList()..sort((a, b) => a.start.compareTo(b.start));

  List<Event> pastBy(Promoter promoter) =>
      eventsBy(promoter).where((e) => e.isPastAt(now)).toList()..sort((a, b) => b.start.compareTo(a.start));

  List<Venue> get venues {
    final byKey = <String, List<Event>>{};
    for (final e in events) {
      byKey.putIfAbsent('${e.venue}|${e.town}', () => []).add(e);
    }
    return [
      for (final entry in byKey.entries)
        Venue(name: entry.key.split('|').first, town: entry.key.split('|').last, events: entry.value),
    ]..sort((a, b) => a.name.compareTo(b.name));
  }

  CatalogState copyWith({CatalogStatus? status, List<Promoter>? promoters, List<Event>? events}) {
    return CatalogState(
      now: now,
      status: status ?? this.status,
      promoters: promoters ?? this.promoters,
      events: events ?? this.events,
    );
  }

  @override
  List<Object?> get props => [now, status, promoters, events];
}
