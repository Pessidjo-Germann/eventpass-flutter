import 'package:equatable/equatable.dart';
import 'package:eventpass_poc/data/models/contributor.dart';
import 'package:eventpass_poc/data/models/gallery.dart';
import 'package:eventpass_poc/data/repositories/community_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'community_state.dart';

class CommunityCubit extends Cubit<CommunityState> {
  CommunityCubit(this._repository) : super(const CommunityState());

  final CommunityRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: CommunityStatus.loading));
    try {
      final galleries = await _repository.fetchGalleries();
      final contributors = await _repository.fetchTopContributors(state.period);
      emit(state.copyWith(status: CommunityStatus.success, galleries: galleries, contributors: contributors));
    } on Object {
      emit(state.copyWith(status: CommunityStatus.failure));
    }
  }

  Future<void> selectPeriod(ContributorPeriod period) async {
    if (period == state.period) return;
    emit(state.copyWith(period: period, contributorsLoading: true));
    try {
      final contributors = await _repository.fetchTopContributors(period);
      if (state.period != period) return;
      emit(state.copyWith(contributors: contributors, contributorsLoading: false));
    } on Object {
      emit(state.copyWith(contributorsLoading: false, status: CommunityStatus.failure));
    }
  }
}
