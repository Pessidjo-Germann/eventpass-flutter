// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AllEventsPage]
class AllEventsRoute extends PageRouteInfo<void> {
  const AllEventsRoute({List<PageRouteInfo>? children})
    : super(AllEventsRoute.name, initialChildren: children);

  static const String name = 'AllEventsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AllEventsPage();
    },
  );
}

/// generated route for
/// [AuthPage]
class AuthRoute extends PageRouteInfo<AuthRouteArgs> {
  AuthRoute({
    AuthMode mode = AuthMode.signIn,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         AuthRoute.name,
         args: AuthRouteArgs(mode: mode, key: key),
         initialChildren: children,
       );

  static const String name = 'AuthRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AuthRouteArgs>(
        orElse: () => const AuthRouteArgs(),
      );
      return AuthPage(mode: args.mode, key: args.key);
    },
  );
}

class AuthRouteArgs {
  const AuthRouteArgs({this.mode = AuthMode.signIn, this.key});

  final AuthMode mode;

  final Key? key;

  @override
  String toString() {
    return 'AuthRouteArgs{mode: $mode, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AuthRouteArgs) return false;
    return mode == other.mode && key == other.key;
  }

  @override
  int get hashCode => mode.hashCode ^ key.hashCode;
}

/// generated route for
/// [CartPage]
class CartRoute extends PageRouteInfo<void> {
  const CartRoute({List<PageRouteInfo>? children})
    : super(CartRoute.name, initialChildren: children);

  static const String name = 'CartRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CartPage();
    },
  );
}

/// generated route for
/// [CommunityPage]
class CommunityRoute extends PageRouteInfo<void> {
  const CommunityRoute({List<PageRouteInfo>? children})
    : super(CommunityRoute.name, initialChildren: children);

  static const String name = 'CommunityRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CommunityPage();
    },
  );
}

/// generated route for
/// [ComponentCatalogPage]
class ComponentCatalogRoute extends PageRouteInfo<void> {
  const ComponentCatalogRoute({List<PageRouteInfo>? children})
    : super(ComponentCatalogRoute.name, initialChildren: children);

  static const String name = 'ComponentCatalogRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ComponentCatalogPage();
    },
  );
}

/// generated route for
/// [DiscoverPage]
class DiscoverRoute extends PageRouteInfo<void> {
  const DiscoverRoute({List<PageRouteInfo>? children})
    : super(DiscoverRoute.name, initialChildren: children);

  static const String name = 'DiscoverRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DiscoverPage();
    },
  );
}

/// generated route for
/// [EventDetailPage]
class EventDetailRoute extends PageRouteInfo<EventDetailRouteArgs> {
  EventDetailRoute({
    required Event event,
    bool isPast = false,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         EventDetailRoute.name,
         args: EventDetailRouteArgs(event: event, isPast: isPast, key: key),
         initialChildren: children,
       );

  static const String name = 'EventDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EventDetailRouteArgs>();
      return EventDetailPage(
        event: args.event,
        isPast: args.isPast,
        key: args.key,
      );
    },
  );
}

class EventDetailRouteArgs {
  const EventDetailRouteArgs({
    required this.event,
    this.isPast = false,
    this.key,
  });

  final Event event;

  final bool isPast;

  final Key? key;

  @override
  String toString() {
    return 'EventDetailRouteArgs{event: $event, isPast: $isPast, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EventDetailRouteArgs) return false;
    return event == other.event && isPast == other.isPast && key == other.key;
  }

  @override
  int get hashCode => event.hashCode ^ isPast.hashCode ^ key.hashCode;
}

/// generated route for
/// [GalleryPage]
class GalleryRoute extends PageRouteInfo<GalleryRouteArgs> {
  GalleryRoute({
    required Gallery gallery,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         GalleryRoute.name,
         args: GalleryRouteArgs(gallery: gallery, key: key),
         initialChildren: children,
       );

  static const String name = 'GalleryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GalleryRouteArgs>();
      return GalleryPage(gallery: args.gallery, key: args.key);
    },
  );
}

class GalleryRouteArgs {
  const GalleryRouteArgs({required this.gallery, this.key});

  final Gallery gallery;

  final Key? key;

  @override
  String toString() {
    return 'GalleryRouteArgs{gallery: $gallery, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GalleryRouteArgs) return false;
    return gallery == other.gallery && key == other.key;
  }

  @override
  int get hashCode => gallery.hashCode ^ key.hashCode;
}

/// generated route for
/// [InfoPage]
class InfoRoute extends PageRouteInfo<InfoRouteArgs> {
  InfoRoute({required String slug, Key? key, List<PageRouteInfo>? children})
    : super(
        InfoRoute.name,
        args: InfoRouteArgs(slug: slug, key: key),
        rawPathParams: {'slug': slug},
        initialChildren: children,
      );

  static const String name = 'InfoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<InfoRouteArgs>(
        orElse: () => InfoRouteArgs(slug: pathParams.getString('slug')),
      );
      return InfoPage(slug: args.slug, key: args.key);
    },
  );
}

class InfoRouteArgs {
  const InfoRouteArgs({required this.slug, this.key});

  final String slug;

  final Key? key;

  @override
  String toString() {
    return 'InfoRouteArgs{slug: $slug, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InfoRouteArgs) return false;
    return slug == other.slug && key == other.key;
  }

  @override
  int get hashCode => slug.hashCode ^ key.hashCode;
}

/// generated route for
/// [MainShellPage]
class MainShellRoute extends PageRouteInfo<void> {
  const MainShellRoute({List<PageRouteInfo>? children})
    : super(MainShellRoute.name, initialChildren: children);

  static const String name = 'MainShellRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MainShellPage();
    },
  );
}

/// generated route for
/// [PromoterPage]
class PromoterRoute extends PageRouteInfo<PromoterRouteArgs> {
  PromoterRoute({
    required Promoter promoter,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         PromoterRoute.name,
         args: PromoterRouteArgs(promoter: promoter, key: key),
         initialChildren: children,
       );

  static const String name = 'PromoterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PromoterRouteArgs>();
      return PromoterPage(promoter: args.promoter, key: args.key);
    },
  );
}

class PromoterRouteArgs {
  const PromoterRouteArgs({required this.promoter, this.key});

  final Promoter promoter;

  final Key? key;

  @override
  String toString() {
    return 'PromoterRouteArgs{promoter: $promoter, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PromoterRouteArgs) return false;
    return promoter == other.promoter && key == other.key;
  }

  @override
  int get hashCode => promoter.hashCode ^ key.hashCode;
}

/// generated route for
/// [PromotersPage]
class PromotersRoute extends PageRouteInfo<void> {
  const PromotersRoute({List<PageRouteInfo>? children})
    : super(PromotersRoute.name, initialChildren: children);

  static const String name = 'PromotersRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PromotersPage();
    },
  );
}

/// generated route for
/// [TicketsPage]
class TicketsRoute extends PageRouteInfo<void> {
  const TicketsRoute({List<PageRouteInfo>? children})
    : super(TicketsRoute.name, initialChildren: children);

  static const String name = 'TicketsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TicketsPage();
    },
  );
}

/// generated route for
/// [VenuesPage]
class VenuesRoute extends PageRouteInfo<void> {
  const VenuesRoute({List<PageRouteInfo>? children})
    : super(VenuesRoute.name, initialChildren: children);

  static const String name = 'VenuesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const VenuesPage();
    },
  );
}
