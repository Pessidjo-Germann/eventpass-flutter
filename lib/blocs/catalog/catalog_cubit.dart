import 'package:equatable/equatable.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:eventpass_poc/data/repositories/event_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit(this._repository, {required DateTime Function() clock}) : super(CatalogState(now: clock()));

  final EventRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: CatalogStatus.loading));
    try {
      final results = await Future.wait([_repository.fetchFeaturedPromoters(), _repository.fetchEvents()]);
      emit(
        state.copyWith(
          status: CatalogStatus.success,
          promoters: results[0] as List<Promoter>,
          events: results[1] as List<Event>,
        ),
      );
    } on Object {
      emit(state.copyWith(status: CatalogStatus.failure));
    }
  }
}
