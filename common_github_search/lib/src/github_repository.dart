import 'package:common_github_search/src/github_cache.dart';
import 'package:common_github_search/src/github_client.dart';
import 'package:common_github_search/src/models/models.dart';

class GithubRepository {
  final GithubCache _cache;
  final GithubClient _client;

  GithubRepository({GithubCache? cache, GithubClient? client})
    : _cache = cache ?? GithubCache(),
      _client = client ?? GithubClient();

  Future<SearchResult> search(String term) async {
    final cacheResult = _cache.get(term);
    if (cacheResult != null) {
      return cacheResult;
    }

    final apiResponse = await _client.search(term);
    _cache.set(term, apiResponse);
    return apiResponse;
  }

  void dispose() {
    _cache.close();
    _client.close();
  }
}
