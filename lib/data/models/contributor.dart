import 'package:equatable/equatable.dart';

enum ContributorPeriod {
  thisMonth('This Month', 'thisMonth', 'Leading the community this month'),
  allTime('All Time', 'allTime', 'Leading the community of all time')
  ;

  const ContributorPeriod(this.label, this.key, this.subtitle);

  final String label;
  final String key;
  final String subtitle;
}

class Contributor extends Equatable {
  const Contributor({
    required this.id,
    required this.name,
    required this.verified,
    required this.founding,
    required this.likes,
    required this.comments,
  });

  factory Contributor.fromJson(Map<String, dynamic> json) => Contributor(
    id: json['id'] as String,
    name: json['name'] as String,
    verified: json['verified'] as bool,
    founding: json['founding'] as bool,
    likes: json['likes'] as int,
    comments: json['comments'] as int,
  );

  final String id;
  final String name;
  final bool verified;
  final bool founding;
  final int likes;
  final int comments;

  String get initials {
    final words = name.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    return words.take(2).map((w) => w[0].toUpperCase()).join();
  }

  @override
  List<Object?> get props => [id, likes, comments];
}
