import '../../core/network/api_client.dart';
import '../../core/network/api_config.dart';
import '../../models/media_item.dart';
import '../../models/movie.dart';
import '../../models/tv_show.dart';
import '../movie_repository.dart';

class RestMovieRepository implements MovieRepository {
  final ApiClient apiClient;

  RestMovieRepository({required this.apiClient});

  @override
  Future<List<MediaItem>> getTrendingMedia() async {
    final response = await apiClient.get(ApiConfig.moviesTrending);
    if (response is List) {
      return response.map((item) => MediaItem.fromJson(item as Map<String, dynamic>)).toList();
    }
    return [];
  }

  @override
  Future<List<Movie>> getPopularMovies() async {
    final response = await apiClient.get(ApiConfig.moviesPopular);
    if (response is List) {
      return response.map((item) => Movie.fromJson(item as Map<String, dynamic>)).toList();
    }
    return [];
  }

  @override
  Future<List<TvShow>> getPopularTvShows() async {
    final response = await apiClient.get(ApiConfig.tvPopular);
    if (response is List) {
      return response.map((item) => TvShow.fromJson(item as Map<String, dynamic>)).toList();
    }
    return [];
  }

  @override
  Future<List<Movie>> getTopRatedMovies() async {
    final response = await apiClient.get(ApiConfig.moviesTopRated);
    if (response is List) {
      return response.map((item) => Movie.fromJson(item as Map<String, dynamic>)).toList();
    }
    return [];
  }

  @override
  Future<List<MediaItem>> search(String query, {String? mediaType}) async {
    final params = <String, dynamic>{'query': query};
    if (mediaType != null && mediaType.isNotEmpty && mediaType != 'all') {
      params['type'] = mediaType;
    }
    final response = await apiClient.get(ApiConfig.search, queryParams: params);
    if (response is List) {
      return response.map((item) => MediaItem.fromJson(item as Map<String, dynamic>)).toList();
    }
    return [];
  }

  @override
  Future<MediaItem> getDetails(int tmdbId, String mediaType) async {
    final response = await apiClient.get('/media/$mediaType/$tmdbId');
    if (mediaType == 'movie') {
      return Movie.fromJson(response as Map<String, dynamic>);
    } else {
      return TvShow.fromJson(response as Map<String, dynamic>);
    }
  }
}
