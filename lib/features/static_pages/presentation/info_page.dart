import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_chrome.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/features/shell/presentation/menu_destination.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class InfoPage extends StatelessWidget {
  const InfoPage({@PathParam('slug') required this.slug, super.key});

  final String slug;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final destination = MenuDestination.fromSlug(slug);
    final title = destination?.label ?? 'Page not found';
    return Scaffold(
      appBar: EpAppHeader(onBack: () => context.router.maybePop()),
      body: ListView(
        padding: const EdgeInsets.all(EpSpacing.page),
        children: [
          EpSurfaceCard(
            padding: const EdgeInsets.all(EpSpacing.xl),
            radius: EpRadius.xlAll,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EpIconTile(
                  icon: destination?.icon ?? LucideIcons.circleHelp,
                  background: c.primarySoft,
                  foreground: c.primary,
                ),
                const SizedBox(width: EpSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: context.text.headline),
                      const SizedBox(height: EpSpacing.xs),
                      Text(
                        'This section is not part of the reference screenshots and will be built in a later phase.',
                        style: context.text.body,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
