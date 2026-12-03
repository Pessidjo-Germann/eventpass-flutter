part of 'discover_bloc.dart';

enum DiscoverStatus { initial, loading, success, failure }

enum DiscoverFilter {
  upcoming('Upcoming'),
  featured('Featured'),
  thisMonth('This Month'),
  justListed('Just Listed')
  ;

  const DiscoverFilter(this.label);

  final String label;
}

class DiscoverState extends Equatable {
  const DiscoverState({
    required this.now,
    this.status = DiscoverStatus.initial,
    this.events = const [],
    this.promoters = const [],
    this.query = '',
    this.category = allCategories,
    this.filter,
    this.date,
  });

  static const allCategories = 'All categories';
  static const justListedWindow = Duration(days: 14);

  final DateTime now;
  final DiscoverStatus status;
  final List<Event> events;
  final List<Promoter> promoters;
  final String query;
  final String category;
  final DiscoverFilter? filter;
  final DateTime? date;

  bool get hasActiveFilters =>
      query.isNotEmpty || category != allCategories || filter != null || date != null;

  List<String> get categories => [
    allCategories,
    ...{for (final e in events) e.category}.toList()..sort(),
  ];

  List<Event> get featuredEvents =>
      events.where((e) => e.featured && !e.isPastAt(now)).toList()
        ..sort((a, b) => a.start.compareTo(b.start));

  List<Event> get upcomingEvents {
    final list = events.where((e) {
      if (e.isPastAt(now) || !e.matches(query)) return false;
      if (category != allCategories && e.category != category) return false;
      if (date != null && !e.occursOn(date!)) return false;
      return switch (filter) {
        null || DiscoverFilter.upcoming => true,
        DiscoverFilter.featured => e.featured,
        DiscoverFilter.thisMonth => e.start.year == now.year && e.start.month == now.month,
        DiscoverFilter.justListed => now.difference(e.listedAt) <= justListedWindow,
      };
    }).toList();
    if (filter == DiscoverFilter.justListed) {
      return list..sort((a, b) => b.listedAt.compareTo(a.listedAt));
    }
    return list..sort((a, b) => a.start.compareTo(b.start));
  }

  List<Event> get pastEvents =>
      events.where((e) => e.isPastAt(now)).toList()..sort((a, b) => b.start.compareTo(a.start));

  DiscoverState copyWith({
    DiscoverStatus? status,
    List<Event>? events,
    List<Promoter>? promoters,
    String? query,
    String? category,
    DiscoverFilter? Function()? filter,
    DateTime? Function()? date,
  }) {
    return DiscoverState(
      now: now,
      status: status ?? this.status,
      events: events ?? this.events,
      promoters: promoters ?? this.promoters,
      query: query ?? this.query,
      category: category ?? this.category,
      filter: filter != null ? filter() : this.filter,
      date: date != null ? date() : this.date,
    );
  }

  @override
  List<Object?> get props => [now, status, events, promoters, query, category, filter, date];
}
