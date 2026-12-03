import 'package:equatable/equatable.dart';

class Promoter extends Equatable {
  const Promoter({
    required this.id,
    required this.name,
    required this.handle,
    required this.verified,
    this.bio,
  });

  factory Promoter.fromJson(Map<String, dynamic> json) => Promoter(
    id: json['id'] as String,
    name: json['name'] as String,
    handle: json['handle'] as String,
    verified: json['verified'] as bool,
    bio: json['bio'] as String?,
  );

  final String id;
  final String name;
  final String handle;
  final bool verified;
  final String? bio;

  String get initials {
    final words = name.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    return words.take(2).map((w) => w[0].toUpperCase()).join();
  }

  @override
  List<Object?> get props => [id];
}
