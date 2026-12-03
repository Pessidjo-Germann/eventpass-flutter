part of 'discover_bloc.dart';

sealed class DiscoverEvent extends Equatable {
  const DiscoverEvent();

  @override
  List<Object?> get props => [];
}

final class DiscoverStarted extends DiscoverEvent {
  const DiscoverStarted();
}

final class DiscoverQueryChanged extends DiscoverEvent {
  const DiscoverQueryChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

final class DiscoverCategoryChanged extends DiscoverEvent {
  const DiscoverCategoryChanged(this.category);

  final String category;

  @override
  List<Object?> get props => [category];
}

final class DiscoverFilterChanged extends DiscoverEvent {
  const DiscoverFilterChanged(this.filter);

  final DiscoverFilter filter;

  @override
  List<Object?> get props => [filter];
}

final class DiscoverDateChanged extends DiscoverEvent {
  const DiscoverDateChanged(this.date);

  final DateTime? date;

  @override
  List<Object?> get props => [date];
}

final class DiscoverFiltersReset extends DiscoverEvent {
  const DiscoverFiltersReset();
}
