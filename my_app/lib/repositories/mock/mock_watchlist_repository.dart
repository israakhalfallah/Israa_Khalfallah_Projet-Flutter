import '../../models/favorite.dart';
import '../../models/media_item.dart';
import '../../models/rating.dart';
import '../../models/watched_history.dart';
import '../../models/watchlist_item.dart';
import '../watchlist_repository.dart';

class MockWatchlistRepository implements WatchlistRepository {
  final List<WatchlistItem> _watchlist = [
    WatchlistItem(
      id: 1,
      userId: 1,
      tmdbId: 693134,
      mediaType: 'movie',
      title: 'Dune : Deuxième Partie',
      posterPath: '/8b8R8l88Qje9dn9OE8PY05Nxl1X.jpg',
      voteAverage: 8.2,
      addedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    WatchlistItem(
      id: 2,
      userId: 1,
      tmdbId: 100088,
      mediaType: 'tv',
      title: 'The Last of Us',
      posterPath: '/dmo6TYuuJgaYinXBPjrgG9mB5od.jpg',
      voteAverage: 8.6,
      addedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  final List<WatchlistItem> _watching = [
    WatchlistItem(
      id: 3,
      userId: 1,
      tmdbId: 66732,
      mediaType: 'tv',
      title: 'Stranger Things',
      posterPath: '/49WJfeN0moxb9IPfGn8AIqMGskD.jpg',
      voteAverage: 8.6,
      addedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  final List<Favorite> _favorites = [
    Favorite(
      id: 1,
      userId: 1,
      tmdbId: 27205,
      mediaType: 'movie',
      title: 'Inception',
      posterPath: '/edv5CZvWj09upOsy2Y6IwDhK8bt.jpg',
      voteAverage: 8.4,
      addedAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    Favorite(
      id: 2,
      userId: 1,
      tmdbId: 94605,
      mediaType: 'tv',
      title: 'Arcane',
      posterPath: '/pTLCakNJsuKnHTQKPcgOUT8wpLr.jpg',
      voteAverage: 8.7,
      addedAt: DateTime.now().subtract(const Duration(days: 12)),
    ),
  ];

  final List<WatchedHistory> _watched = [
    WatchedHistory(
      id: 1,
      userId: 1,
      tmdbId: 1396,
      mediaType: 'tv',
      title: 'Breaking Bad',
      posterPath: '/ztkUQFLlC19CCMYHW9o1zWhJRNq.jpg',
      personalRating: 9.5,
      watchedAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
    WatchedHistory(
      id: 2,
      userId: 1,
      tmdbId: 157336,
      mediaType: 'movie',
      title: 'Interstellar',
      posterPath: '/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
      personalRating: 9.0,
      watchedAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
  ];

  final Map<String, Rating> _ratings = {
    'tv_1396': Rating(
      id: 1,
      userId: 1,
      tmdbId: 1396,
      mediaType: 'tv',
      score: 9.5,
      comment: 'Un chef d''œuvre absolu !',
    ),
    'movie_157336': Rating(
      id: 2,
      userId: 1,
      tmdbId: 157336,
      mediaType: 'movie',
      score: 9.0,
      comment: 'Bande son incroyable de Hans Zimmer.',
    ),
  };

  @override
  Future<List<WatchlistItem>> getWatchlist() async {
    return List.from(_watchlist);
  }

  @override
  Future<List<WatchlistItem>> getWatching() async {
    return List.from(_watching);
  }

  @override
  Future<List<Favorite>> getFavorites() async {
    return List.from(_favorites);
  }

  @override
  Future<List<WatchedHistory>> getWatchedHistory() async {
    return List.from(_watched);
  }

  @override
  Future<void> addToWatchlist(MediaItem item) async {
    _watching.removeWhere((w) => w.tmdbId == item.tmdbId && w.mediaType == item.mediaType);
    if (!_watchlist.any((w) => w.tmdbId == item.tmdbId && w.mediaType == item.mediaType)) {
      _watchlist.add(
        WatchlistItem(
          id: DateTime.now().millisecondsSinceEpoch,
          userId: 1,
          tmdbId: item.tmdbId,
          mediaType: item.mediaType,
          title: item.title,
          posterPath: item.posterPath,
          voteAverage: item.voteAverage,
          addedAt: DateTime.now(),
        ),
      );
    }
  }

  @override
  Future<void> removeFromWatchlist(int tmdbId, String mediaType) async {
    _watchlist.removeWhere((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  @override
  Future<void> addToWatching(MediaItem item) async {
    _watchlist.removeWhere((w) => w.tmdbId == item.tmdbId && w.mediaType == item.mediaType);
    if (!_watching.any((w) => w.tmdbId == item.tmdbId && w.mediaType == item.mediaType)) {
      _watching.add(
        WatchlistItem(
          id: DateTime.now().millisecondsSinceEpoch,
          userId: 1,
          tmdbId: item.tmdbId,
          mediaType: item.mediaType,
          title: item.title,
          posterPath: item.posterPath,
          voteAverage: item.voteAverage,
          addedAt: DateTime.now(),
        ),
      );
    }
  }

  @override
  Future<void> removeFromWatching(int tmdbId, String mediaType) async {
    _watching.removeWhere((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  @override
  Future<void> toggleFavorite(MediaItem item) async {
    final index = _favorites.indexWhere((f) => f.tmdbId == item.tmdbId && f.mediaType == item.mediaType);
    if (index >= 0) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(
        Favorite(
          id: DateTime.now().millisecondsSinceEpoch,
          userId: 1,
          tmdbId: item.tmdbId,
          mediaType: item.mediaType,
          title: item.title,
          posterPath: item.posterPath,
          voteAverage: item.voteAverage,
          addedAt: DateTime.now(),
        ),
      );
    }
  }

  @override
  Future<void> markAsWatched(MediaItem item, {double? personalRating}) async {
    _watchlist.removeWhere((w) => w.tmdbId == item.tmdbId && w.mediaType == item.mediaType);
    _watching.removeWhere((w) => w.tmdbId == item.tmdbId && w.mediaType == item.mediaType);
    _watched.removeWhere((w) => w.tmdbId == item.tmdbId && w.mediaType == item.mediaType);
    _watched.insert(
      0,
      WatchedHistory(
        id: DateTime.now().millisecondsSinceEpoch,
        userId: 1,
        tmdbId: item.tmdbId,
        mediaType: item.mediaType,
        title: item.title,
        posterPath: item.posterPath,
        personalRating: personalRating,
        watchedAt: DateTime.now(),
      ),
    );

    if (personalRating != null) {
      await rateMedia(item.tmdbId, item.mediaType, personalRating);
    }
  }

  @override
  Future<void> removeFromWatched(int tmdbId, String mediaType) async {
    _watched.removeWhere((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  @override
  Future<void> rateMedia(int tmdbId, String mediaType, double score, {String? comment}) async {
    final key = '${mediaType}_$tmdbId';
    _ratings[key] = Rating(
      id: DateTime.now().millisecondsSinceEpoch,
      userId: 1,
      tmdbId: tmdbId,
      mediaType: mediaType,
      score: score,
      comment: comment,
      ratedAt: DateTime.now(),
    );

    final watchedIndex = _watched.indexWhere((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
    if (watchedIndex >= 0) {
      final existing = _watched[watchedIndex];
      _watched[watchedIndex] = WatchedHistory(
        id: existing.id,
        userId: existing.userId,
        tmdbId: existing.tmdbId,
        mediaType: existing.mediaType,
        title: existing.title,
        posterPath: existing.posterPath,
        personalRating: score,
        watchedAt: existing.watchedAt,
      );
    }
  }

  @override
  Future<Rating?> getPersonalRating(int tmdbId, String mediaType) async {
    return _ratings['${mediaType}_$tmdbId'];
  }

  @override
  Future<bool> isFavorite(int tmdbId, String mediaType) async {
    return _favorites.any((f) => f.tmdbId == tmdbId && f.mediaType == mediaType);
  }

  @override
  Future<bool> isInWatchlist(int tmdbId, String mediaType) async {
    return _watchlist.any((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  @override
  Future<bool> isWatching(int tmdbId, String mediaType) async {
    return _watching.any((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  @override
  Future<bool> isWatched(int tmdbId, String mediaType) async {
    return _watched.any((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }
}
