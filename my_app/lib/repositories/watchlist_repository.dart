import '../models/favorite.dart';
import '../models/media_item.dart';
import '../models/rating.dart';
import '../models/watched_history.dart';
import '../models/watchlist_item.dart';

abstract class WatchlistRepository {
  Future<List<WatchlistItem>> getWatchlist();
  Future<List<WatchlistItem>> getWatching();
  Future<List<Favorite>> getFavorites();
  Future<List<WatchedHistory>> getWatchedHistory();

  Future<void> addToWatchlist(MediaItem item);
  Future<void> removeFromWatchlist(int tmdbId, String mediaType);

  Future<void> addToWatching(MediaItem item);
  Future<void> removeFromWatching(int tmdbId, String mediaType);

  Future<void> toggleFavorite(MediaItem item);
  Future<void> markAsWatched(MediaItem item, {double? personalRating});
  Future<void> removeFromWatched(int tmdbId, String mediaType);

  Future<void> rateMedia(int tmdbId, String mediaType, double score, {String? comment});
  Future<Rating?> getPersonalRating(int tmdbId, String mediaType);

  Future<bool> isFavorite(int tmdbId, String mediaType);
  Future<bool> isInWatchlist(int tmdbId, String mediaType);
  Future<bool> isWatching(int tmdbId, String mediaType);
  Future<bool> isWatched(int tmdbId, String mediaType);
}
