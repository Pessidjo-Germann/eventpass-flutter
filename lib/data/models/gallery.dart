import 'package:equatable/equatable.dart';

class Gallery extends Equatable {
  const Gallery({
    required this.id,
    required this.title,
    required this.emoji,
    required this.subtitle,
    required this.category,
    required this.photoCount,
  });

  factory Gallery.fromJson(Map<String, dynamic> json) => Gallery(
    id: json['id'] as String,
    title: json['title'] as String,
    emoji: json['emoji'] as String,
    subtitle: json['subtitle'] as String,
    category: json['category'] as String,
    photoCount: json['photoCount'] as int,
  );

  final String id;
  final String title;
  final String emoji;
  final String subtitle;
  final String category;
  final int photoCount;

  @override
  List<Object?> get props => [id, photoCount];
}
