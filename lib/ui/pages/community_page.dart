import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/di/injection.dart';
import 'package:eventpass_poc/blocs/community/community_cubit.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_chips.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/data/models/contributor.dart';
import 'package:eventpass_poc/ui/widgets/community/gallery_tile.dart';
import 'package:eventpass_poc/ui/widgets/community/leaderboard_row.dart';
import 'package:eventpass_poc/ui/widgets/discover/horizontal_carousel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = getIt<CommunityCubit>();
        unawaited(cubit.load());
        return cubit;
      },
      child: const CommunityView(),
    );
  }
}

class CommunityView extends StatelessWidget {
  const CommunityView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final cubit = context.read<CommunityCubit>();
    return BlocBuilder<CommunityCubit, CommunityState>(
      builder: (context, state) {
        return RefreshIndicator(
          color: c.primary,
          onRefresh: cubit.load,
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: EpSpacing.xxl),
            children: [
              _pad(const _IntroCard()),
              const SizedBox(height: EpSpacing.xxl),
              _pad(const EpSectionHeader(title: 'Event Galleries', icon: LucideIcons.images)),
              const SizedBox(height: EpSpacing.lg),
              if (state.status == CommunityStatus.failure)
                _pad(
                  _Retry(onRetry: () => unawaited(cubit.load())),
                )
              else if (state.status != CommunityStatus.success)
                const SizedBox(
                  height: GalleryTile.height,
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                HorizontalCarousel(
                  height: GalleryTile.height,
                  itemCount: state.galleries.length,
                  itemBuilder: (_, i) => GalleryTile(
                    gallery: state.galleries[i],
                    onTap: () => ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(const SnackBar(content: Text('Galleries are coming soon.'))),
                  ),
                ),
              const SizedBox(height: EpSpacing.section),
              _pad(_TopContributorsCard(state: state, onPeriod: (p) => unawaited(cubit.selectPeriod(p)))),
            ],
          ),
        );
      },
    );
  }

  static Widget _pad(Widget child) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: EpSpacing.page),
    child: child,
  );
}

class _IntroCard extends StatelessWidget {
  const _IntroCard();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return EpSurfaceCard(
      padding: const EdgeInsets.all(EpSpacing.xl),
      radius: EpRadius.xlAll,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EpIconTile(icon: LucideIcons.users, background: c.primarySoft, foreground: c.primary, size: 52),
          const SizedBox(width: EpSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Community', style: context.text.headline.copyWith(fontSize: 22)),
                const SizedBox(height: EpSpacing.xs),
                Text(
                  'Discuss events, share feedback, and connect with promoters and attendees',
                  style: context.text.body,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopContributorsCard extends StatelessWidget {
  const _TopContributorsCard({required this.state, required this.onPeriod});

  final CommunityState state;
  final ValueChanged<ContributorPeriod> onPeriod;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return EpSurfaceCard(
      padding: const EdgeInsets.all(EpSpacing.xl),
      radius: EpRadius.xlAll,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              EpIconTile(
                icon: LucideIcons.trophy,
                background: c.trophySoft,
                foreground: c.rankGold,
                size: 40,
              ),
              const SizedBox(width: EpSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Top Contributors', style: context.text.title),
                    const SizedBox(height: EpSpacing.xxs),
                    Text(state.period.subtitle, style: context.text.caption),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: EpSpacing.lg),
          EpChipGroup<ContributorPeriod>(
            values: ContributorPeriod.values,
            selected: state.period,
            compact: true,
            scrollable: false,
            labelOf: (p) => p.label,
            onSelected: onPeriod,
          ),
          const SizedBox(height: EpSpacing.md),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: state.contributorsLoading ? 0.4 : 1,
            child: Column(
              children: [
                for (var i = 0; i < state.contributors.length; i++)
                  LeaderboardRow(rank: i + 1, contributor: state.contributors[i]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Retry extends StatelessWidget {
  const _Retry({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text('We could not load the community.', style: context.text.body)),
        TextButton(
          onPressed: onRetry,
          child: Text('Try again', style: context.text.label.copyWith(color: context.colors.primary)),
        ),
      ],
    );
  }
}
