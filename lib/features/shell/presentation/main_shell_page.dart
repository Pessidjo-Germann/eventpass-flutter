import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/core/widgets/ep_chrome.dart';
import 'package:eventpass_poc/features/shell/presentation/ep_drawer.dart';
import 'package:eventpass_poc/features/shell/presentation/menu_destination.dart';
import 'package:flutter/material.dart';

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
            onCart: () => _showComingSoon(context, 'Cart'),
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
    unawaited(context.router.push(InfoRoute(slug: destination.slug)));
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$feature is coming in a later phase of this demo.')));
  }
}
