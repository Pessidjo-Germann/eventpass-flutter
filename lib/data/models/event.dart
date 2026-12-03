import 'package:equatable/equatable.dart';
import 'package:eventpass_poc/data/models/ticket_tier.dart';

class Event extends Equatable {
  const Event({
    required this.id,
    required this.title,
    required this.category,
    required this.venue,
    required this.town,
    required this.start,
    required this.end,
    required this.priceFrom,
    required this.organizer,
    required this.organizerVerified,
    required this.featured,
    required this.listedAt,
    this.recurrence,
    this.ticketsSold,
    this.capacity,
  });

  final String id;
  final String title;
  final String category;
  final String venue;
  final String town;
  final DateTime start;
  final DateTime end;
  final int priceFrom;
  final String organizer;
  final bool organizerVerified;
  final bool featured;
  final DateTime listedAt;
  final String? recurrence;
  final int? ticketsSold;
  final int? capacity;

  String get location => '$venue, $town';

  bool get isMultiDay => end.difference(start).inHours >= 24;

  bool get showsTicketProgress => ticketsSold != null && capacity != null && capacity! > 0;

  double get soldRatio => showsTicketProgress ? ticketsSold! / capacity! : 0;

  List<TicketTier> get tiers => [
    TicketTier(id: '$id-general', name: 'General Admission', description: 'Standard entry', price: priceFrom),
    TicketTier(
      id: '$id-vip',
      name: 'VIP',
      description: 'Priority entry and reserved area',
      price: (priceFrom * 2.5 / 500).round() * 500,
    ),
  ];

  String get description =>
      'Join $organizer for $title at $venue. Expect a great crowd, a curated line-up and an unforgettable night '
      'in $town. Tickets are delivered instantly as QR codes.';

  bool isPastAt(DateTime now) => end.isBefore(now);

  bool occursOn(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    final s = DateTime(start.year, start.month, start.day);
    final e = DateTime(end.year, end.month, end.day);
    return !d.isBefore(s) && !d.isAfter(e);
  }

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return [title, venue, town, organizer, category].any((f) => f.toLowerCase().contains(q));
  }

  @override
  List<Object?> get props => [id, start, end];
}
