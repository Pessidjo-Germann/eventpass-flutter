import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_inputs.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(EpSpacing.page, EpSpacing.xxl, EpSpacing.page, EpSpacing.section),
      children: [
        Text('Your Ultimate Event\nExperience.', style: context.text.display, textAlign: TextAlign.center),
        const SizedBox(height: EpSpacing.md),
        Text(
          'Tickets to the hottest parties, concerts, cultural, sports and other events — all in one place.',
          style: context.text.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: EpSpacing.section),
        const EpSearchBar(),
        const SizedBox(height: EpSpacing.section),
        const EpSectionHeader(title: 'Upcoming Events', icon: LucideIcons.calendarDays),
      ],
    );
  }
}
