import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/gallery.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:eventpass_poc/ui/pages/all_events_page.dart';
import 'package:eventpass_poc/ui/pages/auth_page.dart';
import 'package:eventpass_poc/ui/pages/cart_page.dart';
import 'package:eventpass_poc/ui/pages/community_page.dart';
import 'package:eventpass_poc/ui/pages/component_catalog_page.dart';
import 'package:eventpass_poc/ui/pages/discover_page.dart';
import 'package:eventpass_poc/ui/pages/event_detail_page.dart';
import 'package:eventpass_poc/ui/pages/gallery_page.dart';
import 'package:eventpass_poc/ui/pages/info_page.dart';
import 'package:eventpass_poc/ui/pages/main_shell_page.dart';
import 'package:eventpass_poc/ui/pages/promoter_page.dart';
import 'package:eventpass_poc/ui/pages/promoters_page.dart';
import 'package:eventpass_poc/ui/pages/tickets_page.dart';
import 'package:eventpass_poc/ui/pages/venues_page.dart';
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
    AutoRoute(page: EventDetailRoute.page, path: '/event'),
    AutoRoute(page: CartRoute.page, path: '/cart'),
    AutoRoute(page: TicketsRoute.page, path: '/tickets'),
    AutoRoute(page: AllEventsRoute.page, path: '/events'),
    AutoRoute(page: PromotersRoute.page, path: '/promoters'),
    AutoRoute(page: PromoterRoute.page, path: '/promoter'),
    AutoRoute(page: GalleryRoute.page, path: '/gallery'),
    AutoRoute(page: VenuesRoute.page, path: '/venues'),
    AutoRoute(page: AuthRoute.page, path: '/auth'),
    AutoRoute(page: InfoRoute.page, path: '/info/:slug'),
    AutoRoute(page: ComponentCatalogRoute.page, path: '/catalog'),
  ];
}
