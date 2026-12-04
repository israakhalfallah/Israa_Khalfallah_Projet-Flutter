import 'package:flutter/material.dart';
import '../../../models/favorite.dart';
import '../../../models/media_item.dart';
import '../../../models/rating.dart';
import '../../../models/watched_history.dart';
import '../../../models/watchlist_item.dart';
import '../../../repositories/watchlist_repository.dart';

class WatchlistProvider extends ChangeNotifier {
  final WatchlistRepository watchlistRepository;

  List<WatchlistItem> _watchlist = [];
  List<WatchlistItem> _watching = [];
  List<Favorite> _favorites = [];
  List<WatchedHistory> _watched = [];
  final Map<String, Rating> _ratingsCache = {};

  bool _isLoading = false;

  WatchlistProvider({required this.watchlistRepository});

  List<WatchlistItem> get watchlist => _watchlist;
  List<WatchlistItem> get watching => _watching;
  List<Favorite> get favorites => _favorites;
  List<WatchedHistory> get watched => _watched;
  bool get isLoading => _isLoading;

  int get watchedMoviesCount => _watched.where((item) => item.mediaType == 'movie').length;
  int get watchedShowsCount => _watched.where((item) => item.mediaType == 'tv').length;
  int get favoritesCount => _favorites.length;
  int get watchlistCount => _watchlist.length;
  int get watchingCount => _watching.length;

  double get averagePersonalRating {
    final ratedItems = _watched.where((item) => item.personalRating != null).toList();
    if (ratedItems.isEmpty) return 0.0;
    final total = ratedItems.fold<double>(0.0, (sum, item) => sum + (item.personalRating ?? 0.0));
    return double.parse((total / ratedItems.length).toStringAsFixed(1));
  }

  Future<void> loadAll() async {
    _isLoading = true;
    notifyListeners();

    try {
      final results = await Future.wait([
        watchlistRepository.getWatchlist(),
        watchlistRepository.getWatching(),
        watchlistRepository.getFavorites(),
        watchlistRepository.getWatchedHistory(),
      ]);

      _watchlist = results[0] as List<WatchlistItem>;
      _watching = results[1] as List<WatchlistItem>;
      _favorites = results[2] as List<Favorite>;
      _watched = results[3] as List<WatchedHistory>;

      // Charger les notes
      for (final item in _watched) {
        final rating = await watchlistRepository.getPersonalRating(item.tmdbId, item.mediaType);
        if (rating != null) {
          _ratingsCache['${item.mediaType}_${item.tmdbId}'] = rating;
        }
      }
    } catch (e) {
      debugPrint('Erreur chargement listes SOA : $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  bool isFavorite(int tmdbId, String mediaType) {
    return _favorites.any((f) => f.tmdbId == tmdbId && f.mediaType == mediaType);
  }

  bool isInWatchlist(int tmdbId, String mediaType) {
    return _watchlist.any((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  bool isWatching(int tmdbId, String mediaType) {
    return _watching.any((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  bool isWatched(int tmdbId, String mediaType) {
    return _watched.any((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  Rating? getPersonalRating(int tmdbId, String mediaType) {
    return _ratingsCache['${mediaType}_$tmdbId'];
  }

  Future<void> toggleFavorite(MediaItem item) async {
    await watchlistRepository.toggleFavorite(item);
    _favorites = await watchlistRepository.getFavorites();
    notifyListeners();
  }

  Future<void> toggleWatchlist(MediaItem item) async {
    if (isInWatchlist(item.tmdbId, item.mediaType)) {
      await watchlistRepository.removeFromWatchlist(item.tmdbId, item.mediaType);
    } else {
      await watchlistRepository.addToWatchlist(item);
    }
    _watchlist = await watchlistRepository.getWatchlist();
    _watching = await watchlistRepository.getWatching();
    notifyListeners();
  }

  Future<void> toggleWatching(MediaItem item) async {
    if (isWatching(item.tmdbId, item.mediaType)) {
      await watchlistRepository.removeFromWatching(item.tmdbId, item.mediaType);
    } else {
      await watchlistRepository.addToWatching(item);
    }
    _watchlist = await watchlistRepository.getWatchlist();
    _watching = await watchlistRepository.getWatching();
    notifyListeners();
  }

  Future<void> markAsWatched(MediaItem item, {double? personalRating}) async {
    await watchlistRepository.markAsWatched(item, personalRating: personalRating);
    _watchlist = await watchlistRepository.getWatchlist();
    _watching = await watchlistRepository.getWatching();
    _watched = await watchlistRepository.getWatchedHistory();
    if (personalRating != null) {
      _ratingsCache['${item.mediaType}_${item.tmdbId}'] = Rating(
        tmdbId: item.tmdbId,
        mediaType: item.mediaType,
        score: personalRating,
      );
    }
    notifyListeners();
  }

  Future<void> removeFromWatchlist(int tmdbId, String mediaType) async {
    await watchlistRepository.removeFromWatchlist(tmdbId, mediaType);
    _watchlist = await watchlistRepository.getWatchlist();
    notifyListeners();
  }

  Future<void> removeFromWatching(int tmdbId, String mediaType) async {
    await watchlistRepository.removeFromWatching(tmdbId, mediaType);
    _watching = await watchlistRepository.getWatching();
    notifyListeners();
  }

  Future<void> removeFromWatched(int tmdbId, String mediaType) async {
    await watchlistRepository.removeFromWatched(tmdbId, mediaType);
    _watched = await watchlistRepository.getWatchedHistory();
    notifyListeners();
  }

  Future<void> rateMedia(int tmdbId, String mediaType, double score, {String? comment}) async {
    await watchlistRepository.rateMedia(tmdbId, mediaType, score, comment: comment);
    final rating = Rating(
      tmdbId: tmdbId,
      mediaType: mediaType,
      score: score,
      comment: comment,
    );
    _ratingsCache['${mediaType}_$tmdbId'] = rating;
    _watched = await watchlistRepository.getWatchedHistory();
    notifyListeners();
  }
}
