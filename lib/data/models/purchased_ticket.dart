import 'package:equatable/equatable.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/ticket_tier.dart';

class PurchasedTicket extends Equatable {
  const PurchasedTicket({
    required this.id,
    required this.event,
    required this.tier,
    required this.purchasedAt,
  });

  final String id;
  final Event event;
  final TicketTier tier;
  final DateTime purchasedAt;

  String get qrPayload => 'EVENTPASS-DEMO-$id';

  @override
  List<Object?> get props => [id];
}
