import 'dart:convert';

import 'package:eventpass_poc/data/models/contributor.dart';
import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/gallery.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:flutter/services.dart';

class MockCatalogSource {
  MockCatalogSource({required AssetBundle bundle, required DateTime Function() clock})
    : _bundle = bundle,
      _clock = clock;

  static const assetPath = 'assets/mock/catalog.json';

  final AssetBundle _bundle;
  final DateTime Function() _clock;
  Map<String, dynamic>? _cache;

  Future<Map<String, dynamic>> _load() async =>
      _cache ??= jsonDecode(await _bundle.loadString(assetPath)) as Map<String, dynamic>;

  Future<List<Event>> events() async {
    final json = await _load();
    final now = _clock();
    final today = DateTime(now.year, now.month, now.day);
    return (json['events'] as List<dynamic>).cast<Map<String, dynamic>>().map((e) {
      final start = today.add(Duration(days: e['startInDays'] as int, hours: e['startHour'] as int));
      final endDays = e['endInDays'] as int?;
      final end = endDays == null
          ? start.add(const Duration(hours: 5))
          : today.add(Duration(days: endDays, hours: (e['startHour'] as int) + 4));
      return Event(
        id: e['id'] as String,
        title: e['title'] as String,
        category: e['category'] as String,
        venue: e['venue'] as String,
        town: e['town'] as String,
        start: start,
        end: end,
        priceFrom: e['priceFrom'] as int,
        organizer: e['organizer'] as String,
        organizerVerified: e['organizerVerified'] as bool,
        featured: e['featured'] as bool,
        listedAt: today.subtract(Duration(days: e['listedDaysAgo'] as int)),
        recurrence: e['recurrence'] as String?,
        ticketsSold: e['ticketsSold'] as int?,
        capacity: e['capacity'] as int?,
      );
    }).toList();
  }

  Future<List<Promoter>> promoters() async {
    final json = await _load();
    return (json['promoters'] as List<dynamic>).cast<Map<String, dynamic>>().map(Promoter.fromJson).toList();
  }

  Future<List<Gallery>> galleries() async {
    final json = await _load();
    return (json['galleries'] as List<dynamic>).cast<Map<String, dynamic>>().map(Gallery.fromJson).toList();
  }

  Future<List<Contributor>> contributors(ContributorPeriod period) async {
    final json = await _load();
    final byPeriod = json['contributors'] as Map<String, dynamic>;
    return (byPeriod[period.key] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map(Contributor.fromJson)
        .toList();
  }
}
