import '../models/media_item.dart';
import '../models/movie.dart';
import '../models/tv_show.dart';

abstract class MovieRepository {
  Future<List<MediaItem>> getTrendingMedia();
  Future<List<Movie>> getPopularMovies();
  Future<List<TvShow>> getPopularTvShows();
  Future<List<Movie>> getTopRatedMovies();
  Future<List<MediaItem>> search(String query, {String? mediaType});
  Future<MediaItem> getDetails(int tmdbId, String mediaType);
}
