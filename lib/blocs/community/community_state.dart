part of 'community_cubit.dart';

enum CommunityStatus { initial, loading, success, failure }

class CommunityState extends Equatable {
  const CommunityState({
    this.status = CommunityStatus.initial,
    this.galleries = const [],
    this.period = ContributorPeriod.thisMonth,
    this.contributors = const [],
    this.contributorsLoading = false,
  });

  final CommunityStatus status;
  final List<Gallery> galleries;
  final ContributorPeriod period;
  final List<Contributor> contributors;
  final bool contributorsLoading;

  CommunityState copyWith({
    CommunityStatus? status,
    List<Gallery>? galleries,
    ContributorPeriod? period,
    List<Contributor>? contributors,
    bool? contributorsLoading,
  }) {
    return CommunityState(
      status: status ?? this.status,
      galleries: galleries ?? this.galleries,
      period: period ?? this.period,
      contributors: contributors ?? this.contributors,
      contributorsLoading: contributorsLoading ?? this.contributorsLoading,
    );
  }

  @override
  List<Object?> get props => [status, galleries, period, contributors, contributorsLoading];
}
