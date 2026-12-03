import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum MenuDestination {
  discover('Discover', LucideIcons.compass, 'discover'),
  community('Community', LucideIcons.messageSquare, 'community'),
  venues('Venues', LucideIcons.mapPin, 'venues'),
  promoters('Promoters', LucideIcons.users, 'promoters'),
  pricing('Pricing', LucideIcons.dollarSign, 'pricing'),
  whyUseUs('Why Use Us', LucideIcons.sparkles, 'why-use-us'),
  about('About', LucideIcons.info, 'about'),
  support('Support', LucideIcons.circleHelp, 'support'),
  contactUs('Contact Us', LucideIcons.mail, 'contact'),
  signIn('Sign In', LucideIcons.logIn, 'sign-in'),
  getStarted('Get Started', LucideIcons.ticket, 'get-started', highlighted: true)
  ;

  const MenuDestination(this.label, this.icon, this.slug, {this.highlighted = false});

  final String label;
  final IconData icon;
  final String slug;
  final bool highlighted;

  int? get tabIndex => switch (this) {
    MenuDestination.discover => 0,
    MenuDestination.community => 1,
    _ => null,
  };

  static MenuDestination? fromSlug(String slug) {
    for (final d in values) {
      if (d.slug == slug) return d;
    }
    return null;
  }
}
