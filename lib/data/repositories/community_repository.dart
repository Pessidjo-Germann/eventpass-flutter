import 'package:eventpass_poc/data/models/contributor.dart';
import 'package:eventpass_poc/data/models/gallery.dart';
import 'package:eventpass_poc/data/sources/mock_catalog_source.dart';

abstract interface class CommunityRepository {
  Future<List<Gallery>> fetchGalleries();
  Future<List<Contributor>> fetchTopContributors(ContributorPeriod period);
}

class MockCommunityRepository implements CommunityRepository {
  MockCommunityRepository(this._source, {this.latency = const Duration(milliseconds: 300)});

  final MockCatalogSource _source;
  final Duration latency;

  @override
  Future<List<Gallery>> fetchGalleries() async {
    await Future<void>.delayed(latency);
    return _source.galleries();
  }

  @override
  Future<List<Contributor>> fetchTopContributors(ContributorPeriod period) async {
    await Future<void>.delayed(latency);
    final list = await _source.contributors(period);
    return list..sort((a, b) => b.likes.compareTo(a.likes));
  }
}
