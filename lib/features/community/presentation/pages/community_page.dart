import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ListView(
      padding: const EdgeInsets.all(EpSpacing.page),
      children: [
        EpSurfaceCard(
          padding: const EdgeInsets.all(EpSpacing.xl),
          radius: EpRadius.xlAll,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EpIconTile(icon: LucideIcons.users, background: c.primarySoft, foreground: c.primary),
              const SizedBox(width: EpSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Community', style: context.text.headline),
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
        ),
        const SizedBox(height: EpSpacing.xxl),
        const EpSectionHeader(title: 'Event Galleries', icon: LucideIcons.images),
      ],
    );
  }
}
