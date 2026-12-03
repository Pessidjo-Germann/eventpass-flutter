import 'package:bloc_test/bloc_test.dart';
import 'package:eventpass_poc/blocs/community/community_cubit.dart';
import 'package:eventpass_poc/data/models/contributor.dart';
import 'package:eventpass_poc/data/models/gallery.dart';
import 'package:eventpass_poc/data/repositories/community_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements CommunityRepository {}

const gallery = Gallery(id: 'g', title: 'T', emoji: '🎶', subtitle: 'S', category: 'Concerts', photoCount: 2);
const month = [Contributor(id: 'a', name: 'A', verified: true, founding: true, likes: 4, comments: 1)];
const allTime = [Contributor(id: 'b', name: 'B', verified: true, founding: false, likes: 9, comments: 3)];

void main() {
  late _MockRepository repository;

  setUpAll(() => registerFallbackValue(ContributorPeriod.thisMonth));

  setUp(() {
    repository = _MockRepository();
    when(() => repository.fetchGalleries()).thenAnswer((_) async => [gallery]);
    when(() => repository.fetchTopContributors(ContributorPeriod.thisMonth)).thenAnswer((_) async => month);
    when(() => repository.fetchTopContributors(ContributorPeriod.allTime)).thenAnswer((_) async => allTime);
  });

  blocTest<CommunityCubit, CommunityState>(
    'loads galleries and this month leaderboard',
    build: () => CommunityCubit(repository),
    act: (c) => c.load(),
    expect: () => [
      const CommunityState(status: CommunityStatus.loading),
      const CommunityState(status: CommunityStatus.success, galleries: [gallery], contributors: month),
    ],
  );

  blocTest<CommunityCubit, CommunityState>(
    'switching period reloads the leaderboard',
    build: () => CommunityCubit(repository),
    seed: () =>
        const CommunityState(status: CommunityStatus.success, galleries: [gallery], contributors: month),
    act: (c) => c.selectPeriod(ContributorPeriod.allTime),
    expect: () => [
      const CommunityState(
        status: CommunityStatus.success,
        galleries: [gallery],
        contributors: month,
        period: ContributorPeriod.allTime,
        contributorsLoading: true,
      ),
      const CommunityState(
        status: CommunityStatus.success,
        galleries: [gallery],
        contributors: allTime,
        period: ContributorPeriod.allTime,
      ),
    ],
  );

  blocTest<CommunityCubit, CommunityState>(
    'selecting the current period does nothing',
    build: () => CommunityCubit(repository),
    act: (c) => c.selectPeriod(ContributorPeriod.thisMonth),
    expect: () => <CommunityState>[],
    verify: (_) => verifyNever(() => repository.fetchTopContributors(any())),
  );

  blocTest<CommunityCubit, CommunityState>(
    'emits failure when loading throws',
    setUp: () => when(() => repository.fetchGalleries()).thenThrow(Exception('offline')),
    build: () => CommunityCubit(repository),
    act: (c) => c.load(),
    expect: () => [
      const CommunityState(status: CommunityStatus.loading),
      const CommunityState(status: CommunityStatus.failure),
    ],
  );
}
