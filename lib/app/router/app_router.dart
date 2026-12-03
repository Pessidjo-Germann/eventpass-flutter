import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/features/catalog/component_catalog_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: ComponentCatalogRoute.page, path: '/', initial: true),
  ];
}
