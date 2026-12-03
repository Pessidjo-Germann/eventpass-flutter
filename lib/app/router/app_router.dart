import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/features/catalog/component_catalog_page.dart';
import 'package:eventpass_poc/features/community/presentation/pages/community_page.dart';
import 'package:eventpass_poc/features/discover/presentation/pages/discover_page.dart';
import 'package:eventpass_poc/features/shell/presentation/main_shell_page.dart';
import 'package:eventpass_poc/features/static_pages/presentation/info_page.dart';
import 'package:flutter/material.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: MainShellRoute.page,
      path: '/',
      initial: true,
      children: [
        AutoRoute(page: DiscoverRoute.page, path: 'discover', initial: true),
        AutoRoute(page: CommunityRoute.page, path: 'community'),
      ],
    ),
    AutoRoute(page: InfoRoute.page, path: '/info/:slug'),
    AutoRoute(page: ComponentCatalogRoute.page, path: '/catalog'),
  ];
}
