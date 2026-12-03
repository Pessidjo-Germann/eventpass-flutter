import 'package:eventpass_poc/core/theme/app_colors.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventPoster extends StatelessWidget {
  const EventPoster({required this.event, this.titleSize = 30, this.topInset = 0, super.key});

  final Event event;
  final double titleSize;
  final double topInset;

  @override
  Widget build(BuildContext context) {
    final base = CategoryColors.of(event.category);
    final hsl = HSLColor.fromColor(base);
    final deep = hsl.withLightness((hsl.lightness * 0.35).clamp(0, 1)).toColor();
    final glow = hsl.withLightness((hsl.lightness + 0.2).clamp(0, 1)).toColor();
    final seed = event.id.hashCode;
    final date = DateFormat('EEE d MMM', 'en_US').format(event.start).toUpperCase();
    return Semantics(
      label: 'Poster for ${event.title}',
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [deep, base, deep],
            stops: const [0, 0.55, 1],
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            for (var i = 0; i < 3; i++)
              Positioned(
                left: ((seed >> (i * 4)) % 100) * 2.4 - 60,
                top: ((seed >> (i * 5 + 2)) % 100) * 2.2 - 40,
                child: Container(
                  width: 140.0 + i * 50,
                  height: 140.0 + i * 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [glow.withValues(alpha: 0.45), glow.withValues(alpha: 0)],
                    ),
                  ),
                ),
              ),
            if (titleSize > 0)
              Padding(
                padding: EdgeInsets.fromLTRB(20, 20 + topInset, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${event.organizer.toUpperCase()} PRESENTS',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.6,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      event.title.toUpperCase(),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: titleSize,
                        height: 1.02,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        shadows: const [Shadow(color: Color(0x66000000), blurRadius: 12)],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            date,
                            style: TextStyle(color: deep, fontSize: 12, fontWeight: FontWeight.w800),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            event.venue.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
