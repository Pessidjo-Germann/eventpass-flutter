import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_badge.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/data/models/contributor.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class LeaderboardRow extends StatelessWidget {
  const LeaderboardRow({required this.rank, required this.contributor, super.key});

  final int rank;
  final Contributor contributor;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      label: 'Rank $rank, ${contributor.name}, ${contributor.likes} likes, ${contributor.comments} comments',
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: EpSpacing.md),
        child: Row(
          children: [
            SizedBox(
              width: 32,
              child: Center(child: _RankMark(rank: rank)),
            ),
            const SizedBox(width: EpSpacing.md),
            EpAvatarRing(initials: contributor.initials, size: 52),
            const SizedBox(width: EpSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: EpSpacing.sm,
                    runSpacing: EpSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        contributor.name,
                        style: context.text.label.copyWith(fontSize: 15, fontWeight: FontWeight.w500),
                      ),
                      if (contributor.verified) EpBadge.verified(context),
                      if (contributor.founding) EpBadge.founding(context),
                    ],
                  ),
                  const SizedBox(height: EpSpacing.xs),
                  Row(
                    children: [
                      Icon(Icons.favorite, size: 14, color: c.heart),
                      const SizedBox(width: EpSpacing.xs),
                      Text('${contributor.likes}', style: context.text.caption),
                      const SizedBox(width: EpSpacing.md),
                      Icon(LucideIcons.messageCircle, size: 14, color: c.textSecondary),
                      const SizedBox(width: EpSpacing.xs),
                      Text('${contributor.comments}', style: context.text.caption),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RankMark extends StatelessWidget {
  const _RankMark({required this.rank});

  final int rank;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return switch (rank) {
      1 => Icon(LucideIcons.crown, size: 22, color: c.rankGold),
      2 => Icon(LucideIcons.medal, size: 22, color: c.rankSilver),
      3 => Icon(LucideIcons.medal, size: 22, color: c.rankBronze),
      _ => Text('$rank', style: context.text.label.copyWith(color: c.textSecondary)),
    };
  }
}
