import 'package:eventpass_poc/ui/widgets/drawer/menu_destination.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class InfoBlock {
  const InfoBlock({required this.icon, required this.title, required this.body, this.highlight});

  final IconData icon;
  final String title;
  final String body;
  final String? highlight;
}

class InfoContent {
  const InfoContent({required this.intro, required this.blocks, this.action});

  final String intro;
  final List<InfoBlock> blocks;
  final String? action;

  static InfoContent? of(MenuDestination destination) => switch (destination) {
    MenuDestination.pricing => const InfoContent(
      intro: 'Simple, transparent pricing. Organizers only pay when they sell tickets.',
      action: 'Start selling',
      blocks: [
        InfoBlock(
          icon: LucideIcons.ticket,
          title: 'Free events',
          highlight: r'J$0',
          body: 'List free events at no cost, with RSVP tracking and QR check-in.',
        ),
        InfoBlock(
          icon: LucideIcons.badgePercent,
          title: 'Paid events',
          highlight: r'5% + J$100',
          body: 'Per ticket sold. Pass the fee to buyers or absorb it, your choice.',
        ),
        InfoBlock(
          icon: LucideIcons.building2,
          title: 'Enterprise',
          highlight: 'Custom',
          body: 'Festivals and venues with recurring programming get volume rates.',
        ),
      ],
    ),
    MenuDestination.whyUseUs => const InfoContent(
      intro: 'Everything you need to run a sold-out event, in one place.',
      blocks: [
        InfoBlock(
          icon: LucideIcons.zap,
          title: 'Instant payouts',
          body: 'Get paid quickly after your event, with clear reporting.',
        ),
        InfoBlock(
          icon: LucideIcons.qrCode,
          title: 'QR check-in',
          body: 'Scan tickets at the door from any phone, even with a weak signal.',
        ),
        InfoBlock(
          icon: LucideIcons.chartColumn,
          title: 'Live analytics',
          body: 'Track sales, traffic and attendance in real time.',
        ),
        InfoBlock(
          icon: LucideIcons.users,
          title: 'Community',
          body: 'Galleries and leaderboards keep your audience engaged after the show.',
        ),
      ],
    ),
    MenuDestination.about => const InfoContent(
      intro: 'A ticketing and discovery platform built for the Caribbean events scene.',
      blocks: [
        InfoBlock(
          icon: LucideIcons.target,
          title: 'Our mission',
          body: 'Make it effortless to find, attend and host great events.',
        ),
        InfoBlock(
          icon: LucideIcons.globe,
          title: 'Local first',
          body: 'Local currency pricing, local promoters and local support.',
        ),
        InfoBlock(
          icon: LucideIcons.info,
          title: 'About this app',
          body:
              'This is an independent demo built with Flutter. All events, people and prices are fictional.',
        ),
      ],
    ),
    MenuDestination.support => const InfoContent(
      intro: 'Answers to the most common questions.',
      action: 'Contact support',
      blocks: [
        InfoBlock(
          icon: LucideIcons.ticket,
          title: 'Where are my tickets?',
          body: 'Purchased tickets appear in My Tickets as QR codes, ready to scan at the door.',
        ),
        InfoBlock(
          icon: LucideIcons.rotateCcw,
          title: 'Can I get a refund?',
          body: "Refunds follow the organizer's policy shown on each event page.",
        ),
        InfoBlock(
          icon: LucideIcons.dollarSign,
          title: 'Which currencies are supported?',
          body: 'Prices can be shown in JMD or USD from the menu.',
        ),
      ],
    ),
    MenuDestination.contactUs => const InfoContent(
      intro: 'We usually reply within one business day.',
      action: 'Send a message',
      blocks: [
        InfoBlock(icon: LucideIcons.mail, title: 'Email', body: 'hello@example.com'),
        InfoBlock(icon: LucideIcons.phone, title: 'Phone', body: '+1 (876) 555-0100'),
        InfoBlock(icon: LucideIcons.mapPin, title: 'Office', body: 'Kingston, Jamaica'),
      ],
    ),
    _ => null,
  };
}
