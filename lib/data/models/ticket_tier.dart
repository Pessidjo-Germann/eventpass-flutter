import 'package:equatable/equatable.dart';

class TicketTier extends Equatable {
  const TicketTier({required this.id, required this.name, required this.description, required this.price});

  final String id;
  final String name;
  final String description;
  final int price;

  @override
  List<Object?> get props => [id, price];
}
