import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/ui/widgets/discover/event_poster.dart';
import 'package:flutter/material.dart';

class HeroCarousel extends StatelessWidget {
  const HeroCarousel({required this.events, required this.onTap, super.key});

  final List<Event> events;
  final ValueChanged<Event> onTap;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: PageView.builder(
        itemCount: events.length,
        itemBuilder: (context, i) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: EpSpacing.page),
          child: GestureDetector(
            onTap: () => onTap(events[i]),
            child: ClipRRect(
              borderRadius: EpRadius.lgAll,
              child: EventPoster(event: events[i], titleSize: 44),
            ),
          ),
        ),
      ),
    );
  }
}
