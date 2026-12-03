import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/core/widgets/ep_chrome.dart';
import 'package:eventpass_poc/ui/pages/auth_page.dart';
import 'package:eventpass_poc/ui/widgets/drawer/ep_drawer.dart';
import 'package:eventpass_poc/ui/widgets/drawer/menu_destination.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key});

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [DiscoverRoute(), CommunityRoute()],
      transitionBuilder: (context, child, animation) => FadeTransition(opacity: animation, child: child),
      builder: (context, child) {
        final tabs = AutoTabsRouter.of(context);
        return Scaffold(
          key: _scaffoldKey,
          appBar: EpAppHeader(
            onBack: tabs.activeIndex == 0 ? null : () => tabs.setActiveIndex(0),
            cartCount: context.select<CartCubit, int>((c) => c.state.itemCount),
            onCart: () => unawaited(context.router.push(const CartRoute())),
            onMenu: () => _scaffoldKey.currentState?.openEndDrawer(),
          ),
          endDrawer: EpDrawer(onSelected: (d) => _onMenuSelected(context, tabs, d)),
          body: child,
          bottomNavigationBar: EpBottomNav(
            items: EpBottomNav.defaultItems,
            currentIndex: tabs.activeIndex,
            onTap: tabs.setActiveIndex,
          ),
        );
      },
    );
  }

  void _onMenuSelected(BuildContext context, TabsRouter tabs, MenuDestination destination) {
    _scaffoldKey.currentState?.closeEndDrawer();
    final tab = destination.tabIndex;
    if (tab != null) {
      tabs.setActiveIndex(tab);
      return;
    }
    final PageRouteInfo route = switch (destination) {
      MenuDestination.promoters => const PromotersRoute(),
      MenuDestination.venues => const VenuesRoute(),
      MenuDestination.signIn => AuthRoute(),
      MenuDestination.getStarted => AuthRoute(mode: AuthMode.getStarted),
      _ => InfoRoute(slug: destination.slug),
    };
    unawaited(context.router.push(route));
  }
}
