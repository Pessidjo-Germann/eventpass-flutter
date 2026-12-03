import 'package:equatable/equatable.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:eventpass_poc/data/repositories/event_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stream_transform/stream_transform.dart';

part 'discover_event.dart';
part 'discover_state.dart';

EventTransformer<E> debounceRestartable<E>(Duration duration) =>
    (events, mapper) => events.debounce(duration).switchMap(mapper);

class DiscoverBloc extends Bloc<DiscoverEvent, DiscoverState> {
  DiscoverBloc({
    required EventRepository repository,
    required DateTime Function() clock,
    Duration searchDebounce = const Duration(milliseconds: 300),
  }) : _repository = repository,
       super(DiscoverState(now: clock())) {
    on<DiscoverStarted>(_onStarted);
    on<DiscoverQueryChanged>(_onQueryChanged, transformer: debounceRestartable(searchDebounce));
    on<DiscoverCategoryChanged>((e, emit) => emit(state.copyWith(category: e.category)));
    on<DiscoverFilterChanged>(
      (e, emit) => emit(state.copyWith(filter: () => state.filter == e.filter ? null : e.filter)),
    );
    on<DiscoverDateChanged>((e, emit) => emit(state.copyWith(date: () => e.date)));
    on<DiscoverFiltersReset>(
      (_, emit) => emit(
        state.copyWith(
          query: '',
          category: DiscoverState.allCategories,
          filter: () => null,
          date: () => null,
        ),
      ),
    );
  }

  final EventRepository _repository;

  Future<void> _onStarted(DiscoverStarted event, Emitter<DiscoverState> emit) async {
    emit(state.copyWith(status: DiscoverStatus.loading));
    try {
      final results = await Future.wait([_repository.fetchEvents(), _repository.fetchFeaturedPromoters()]);
      emit(
        state.copyWith(
          status: DiscoverStatus.success,
          events: results[0] as List<Event>,
          promoters: results[1] as List<Promoter>,
        ),
      );
    } on Object {
      emit(state.copyWith(status: DiscoverStatus.failure));
    }
  }

  void _onQueryChanged(DiscoverQueryChanged event, Emitter<DiscoverState> emit) {
    emit(state.copyWith(query: event.query.trim()));
  }
}
