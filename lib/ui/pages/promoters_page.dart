import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/ui/widgets/catalog_scope.dart';
import 'package:eventpass_poc/ui/widgets/discover/promoter_card.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class PromotersPage extends StatelessWidget {
  const PromotersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SubPageHeader(),
      body: CatalogScope(
        builder: (context, state) => CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                EpSpacing.page,
                EpSpacing.page,
                EpSpacing.page,
                EpSpacing.lg,
              ),
              sliver: SliverToBoxAdapter(
                child: EpSectionHeader(
                  title: 'Promoters',
                  icon: LucideIcons.mic,
                  subtitle: 'Event organizers',
                  trailingText: '${state.promoters.length} promoters',
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(EpSpacing.page, 0, EpSpacing.page, EpSpacing.section),
              sliver: SliverGrid.builder(
                itemCount: state.promoters.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: EpSpacing.lg,
                  crossAxisSpacing: EpSpacing.lg,
                  mainAxisExtent: PromoterCard.height,
                ),
                itemBuilder: (context, i) => PromoterCard(
                  promoter: state.promoters[i],
                  onTap: () => unawaited(context.router.push(PromoterRoute(promoter: state.promoters[i]))),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
