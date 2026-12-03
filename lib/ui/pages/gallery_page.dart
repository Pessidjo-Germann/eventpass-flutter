import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/core/theme/app_colors.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_badge.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:eventpass_poc/data/models/gallery.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

@RoutePage()
class GalleryPage extends StatelessWidget {
  const GalleryPage({required this.gallery, super.key});

  final Gallery gallery;

  void _soon(BuildContext context, String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  @override
  Widget build(BuildContext context) {
    final base = CategoryColors.of(gallery.category);
    return Scaffold(
      appBar: const SubPageHeader(),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(EpSpacing.page),
            sliver: SliverList.list(
              children: [
                Text(
                  '${gallery.emoji} ${gallery.title}',
                  style: context.text.headline.copyWith(fontSize: 24),
                ),
                const SizedBox(height: EpSpacing.sm),
                Wrap(
                  spacing: EpSpacing.sm,
                  runSpacing: EpSpacing.sm,
                  children: [
                    EpBadge.category(gallery.category),
                    EpBadge.photoCount(context, gallery.photoCount),
                  ],
                ),
                const SizedBox(height: EpSpacing.md),
                Text(
                  'Photos shared by attendees. Upload yours to appear in the Top Contributors leaderboard.',
                  style: context.text.body,
                ),
                const SizedBox(height: EpSpacing.lg),
                Align(
                  alignment: Alignment.centerLeft,
                  child: EpPrimaryButton(
                    label: 'Add Photos',
                    leadingIcon: LucideIcons.camera,
                    onPressed: () => _soon(context, 'Uploads are not available in this demo.'),
                  ),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(EpSpacing.page, 0, EpSpacing.page, EpSpacing.section),
            sliver: SliverGrid.builder(
              itemCount: gallery.photoCount,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: EpSpacing.sm,
                crossAxisSpacing: EpSpacing.sm,
              ),
              itemBuilder: (context, i) {
                final hsl = HSLColor.fromColor(base);
                final shade = hsl
                    .withLightness((hsl.lightness * (0.45 + 0.12 * (i % 4))).clamp(0, 1))
                    .toColor();
                return ClipRRect(
                  borderRadius: EpRadius.mdAll,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [base, shade],
                      ),
                    ),
                    child: Center(
                      child: Icon(LucideIcons.image, color: Colors.white.withValues(alpha: 0.6)),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
