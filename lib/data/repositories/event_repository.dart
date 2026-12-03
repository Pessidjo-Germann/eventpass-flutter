import 'package:eventpass_poc/data/models/event.dart';
import 'package:eventpass_poc/data/models/promoter.dart';
import 'package:eventpass_poc/data/sources/mock_catalog_source.dart';

abstract interface class EventRepository {
  Future<List<Event>> fetchEvents();
  Future<List<Promoter>> fetchFeaturedPromoters();
}

class MockEventRepository implements EventRepository {
  MockEventRepository(this._source, {this.latency = const Duration(milliseconds: 400)});

  final MockCatalogSource _source;
  final Duration latency;

  @override
  Future<List<Event>> fetchEvents() async {
    await Future<void>.delayed(latency);
    return _source.events();
  }

  @override
  Future<List<Promoter>> fetchFeaturedPromoters() async {
    await Future<void>.delayed(latency);
    return _source.promoters();
  }
}
