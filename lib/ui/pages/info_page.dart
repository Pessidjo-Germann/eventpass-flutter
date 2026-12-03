import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/ui/widgets/drawer/menu_destination.dart';
import 'package:eventpass_poc/ui/widgets/info/info_content.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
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
    final content = destination == null ? null : InfoContent.of(destination);
    return Scaffold(
      appBar: const SubPageHeader(),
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
                      Text(
                        content == null ? 'Page not found' : destination!.label,
                        style: context.text.headline,
                      ),
                      const SizedBox(height: EpSpacing.xs),
                      Text(
                        content?.intro ?? 'This page does not exist.',
                        style: context.text.body,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (content != null) ...[
            const SizedBox(height: EpSpacing.xl),
            for (final block in content.blocks) ...[
              _BlockCard(block: block),
              const SizedBox(height: EpSpacing.md),
            ],
            if (content.action != null) ...[
              const SizedBox(height: EpSpacing.lg),
              EpPrimaryButton(
                label: content.action!,
                expanded: true,
                trailingIcon: LucideIcons.arrowRight,
                onPressed: () => ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(const SnackBar(content: Text('Not available in this demo.'))),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _BlockCard extends StatelessWidget {
  const _BlockCard({required this.block});

  final InfoBlock block;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return EpSurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EpIconTile(icon: block.icon, background: c.primarySoft, foreground: c.primary, size: 40),
          const SizedBox(width: EpSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(block.title, style: context.text.title)),
                    if (block.highlight != null)
                      Text(block.highlight!, style: context.text.title.copyWith(color: c.primary)),
                  ],
                ),
                const SizedBox(height: EpSpacing.xxs),
                Text(block.body, style: context.text.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
