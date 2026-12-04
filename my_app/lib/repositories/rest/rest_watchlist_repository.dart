import '../../core/network/api_client.dart';
import '../../core/network/api_config.dart';
import '../../models/favorite.dart';
import '../../models/media_item.dart';
import '../../models/movie.dart';
import '../../models/rating.dart';
import '../../models/watched_history.dart';
import '../../models/watchlist_item.dart';
import '../mock/mock_movie_repository.dart';
import '../watchlist_repository.dart';

class RestWatchlistRepository implements WatchlistRepository {
  final ApiClient apiClient;
  final bool Function()? isAuthenticated;

  RestWatchlistRepository({
    required this.apiClient,
    this.isAuthenticated,
  });

  bool get _canCallBackend => isAuthenticated == null || isAuthenticated!();

  Map<String, dynamic> _filmPayload(MediaItem item) {
    return {
      'tmdbId': item.tmdbId,
      'mediaType': item.mediaType,
      'titre': item.title,
      'description': item.overview,
      'genre': item.genres.join(', '),
      if (item.releaseDate != null && item.releaseDate!.length == 10)
        'dateSortie': item.releaseDate,
      if (item is Movie && item.runtimeMinutes != null)
        'duree': item.runtimeMinutes,
      'posterPath': item.posterPath,
      'voteAverage': item.voteAverage,
    };
  }

  Future<List<Map<String, dynamic>>> _fetchFilms({
    Map<String, dynamic>? queryParams,
  }) async {
    if (!_canCallBackend) return [];
    final response = await apiClient.get(
      ApiConfig.films,
      queryParams: queryParams,
    );
    if (response is List) {
      return response.whereType<Map<String, dynamic>>().toList();
    }
    return [];
  }

  Future<Map<String, dynamic>?> _findFilm(int tmdbId, String mediaType) async {
    final all = await _fetchFilms();
    for (final f in all) {
      final fTmdbId = (f['tmdbId'] as num?)?.toInt();
      final fType = (f['mediaType'] ?? 'movie').toString();
      if (fTmdbId == tmdbId && fType == mediaType) {
        return f;
      }
    }
    return null;
  }

  WatchlistItem _toWatchlistItem(Map<String, dynamic> json) {
    return WatchlistItem(
      id: (json['id'] as num?)?.toInt(),
      tmdbId: (json['tmdbId'] as num?)?.toInt() ?? 0,
      mediaType: (json['mediaType'] ?? 'movie').toString(),
      title: (json['titre'] ?? json['title'] ?? '').toString(),
      posterPath: json['posterPath']?.toString(),
      voteAverage: (json['voteAverage'] as num?)?.toDouble() ?? 0.0,
      addedAt: json['dateAjout'] != null
          ? DateTime.tryParse(json['dateAjout'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  Favorite _toFavorite(Map<String, dynamic> json) {
    return Favorite(
      id: (json['id'] as num?)?.toInt(),
      tmdbId: (json['tmdbId'] as num?)?.toInt() ?? 0,
      mediaType: (json['mediaType'] ?? 'movie').toString(),
      title: (json['titre'] ?? json['title'] ?? '').toString(),
      posterPath: json['posterPath']?.toString(),
      voteAverage: (json['voteAverage'] as num?)?.toDouble() ?? 0.0,
      addedAt: json['dateAjout'] != null
          ? DateTime.tryParse(json['dateAjout'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  WatchedHistory _toWatchedHistory(Map<String, dynamic> json) {
    return WatchedHistory(
      id: (json['id'] as num?)?.toInt(),
      tmdbId: (json['tmdbId'] as num?)?.toInt() ?? 0,
      mediaType: (json['mediaType'] ?? 'movie').toString(),
      title: (json['titre'] ?? json['title'] ?? '').toString(),
      posterPath: json['posterPath']?.toString(),
      personalRating: (json['notePersonnelle'] as num?)?.toDouble(),
      watchedAt: json['dateAjout'] != null
          ? DateTime.tryParse(json['dateAjout'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  @override
  Future<List<WatchlistItem>> getWatchlist() async {
    final list = await _fetchFilms(queryParams: {'statut': 'avoir'});
    return list.map(_toWatchlistItem).toList();
  }

  @override
  Future<List<WatchlistItem>> getWatching() async {
    final list = await _fetchFilms(queryParams: {'statut': 'encours'});
    return list.map(_toWatchlistItem).toList();
  }

  @override
  Future<List<Favorite>> getFavorites() async {
    final list = await _fetchFilms(queryParams: {'favori': 'true'});
    return list.map(_toFavorite).toList();
  }

  @override
  Future<List<WatchedHistory>> getWatchedHistory() async {
    final list = await _fetchFilms(queryParams: {'statut': 'vu'});
    return list.map(_toWatchedHistory).toList();
  }

  @override
  Future<void> addToWatchlist(MediaItem item) async {
    if (!_canCallBackend) return;
    await apiClient.post(
      ApiConfig.films,
      body: {
        ..._filmPayload(item),
        'statut': 'avoir',
      },
    );
  }

  @override
  Future<void> addToWatching(MediaItem item) async {
    if (!_canCallBackend) return;
    await apiClient.post(
      ApiConfig.films,
      body: {
        ..._filmPayload(item),
        'statut': 'encours',
      },
    );
  }

  @override
  Future<void> markAsWatched(MediaItem item, {double? personalRating}) async {
    if (!_canCallBackend) return;
    final saved = await apiClient.post(
      ApiConfig.films,
      body: {
        ..._filmPayload(item),
        'statut': 'vu',
        'notePersonnelle': ?personalRating,
      },
    );
    if (personalRating != null && saved is Map<String, dynamic> && saved['id'] != null) {
      await _syncAvis(
        filmId: (saved['id'] as num).toInt(),
        score: personalRating,
      );
    }
  }

  @override
  Future<void> toggleFavorite(MediaItem item) async {
    if (!_canCallBackend) return;
    final existing = await _findFilm(item.tmdbId, item.mediaType);
    if (existing != null && existing['id'] != null) {
      final isCurrentlyFav = existing['favori'] == true;
      final newFav = !isCurrentlyFav;
      final hasStatus = existing['statut'] != null &&
          existing['statut'].toString().isNotEmpty;

      if (!newFav && !hasStatus) {
        await apiClient.delete('${ApiConfig.films}/${existing['id']}');
      } else {
        await apiClient.put(
          '${ApiConfig.films}/${existing['id']}',
          body: {
            ...existing,
            'favori': newFav,
          },
        );
      }
    } else {
      await apiClient.post(
        ApiConfig.films,
        body: {
          ..._filmPayload(item),
          'favori': true,
        },
      );
    }
  }

  Future<void> _clearStatusOrDelete(int tmdbId, String mediaType) async {
    if (!_canCallBackend) return;
    final existing = await _findFilm(tmdbId, mediaType);
    if (existing == null || existing['id'] == null) return;

    final isFav = existing['favori'] == true;
    if (isFav) {
      await apiClient.put(
        '${ApiConfig.films}/${existing['id']}',
        body: {
          ...existing,
          'statut': null,
        },
      );
    } else {
      await apiClient.delete('${ApiConfig.films}/${existing['id']}');
    }
  }

  @override
  Future<void> removeFromWatchlist(int tmdbId, String mediaType) async {
    await _clearStatusOrDelete(tmdbId, mediaType);
  }

  @override
  Future<void> removeFromWatching(int tmdbId, String mediaType) async {
    await _clearStatusOrDelete(tmdbId, mediaType);
  }

  @override
  Future<void> removeFromWatched(int tmdbId, String mediaType) async {
    await _clearStatusOrDelete(tmdbId, mediaType);
  }

  Future<void> _syncAvis({
    required int filmId,
    required double score,
    String? comment,
  }) async {
    try {
      await apiClient.post(
        ApiConfig.avis,
        body: {
          'filmId': filmId,
          'note': score,
          'commentaire': ?comment,
        },
      );
    } catch (_) {
      // Ne bloque pas l'interface si /api/avis échoue indépendamment de /api/films
    }
  }

  @override
  Future<void> rateMedia(
    int tmdbId,
    String mediaType,
    double score, {
    String? comment,
  }) async {
    if (!_canCallBackend) return;
    final existing = await _findFilm(tmdbId, mediaType);
    dynamic saved;
    if (existing != null && existing['id'] != null) {
      saved = await apiClient.put(
        '${ApiConfig.films}/${existing['id']}',
        body: {
          ...existing,
          'notePersonnelle': score,
          'commentaire': ?comment,
        },
      );
    } else {
      final catalogItem = await MockMovieRepository().getDetails(tmdbId, mediaType);
      final payload = (catalogItem.tmdbId == tmdbId)
          ? _filmPayload(catalogItem)
          : {
              'tmdbId': tmdbId,
              'mediaType': mediaType,
              'titre': 'Film #$tmdbId',
            };
      saved = await apiClient.post(
        ApiConfig.films,
        body: {
          ...payload,
          'statut': 'vu',
          'notePersonnelle': score,
          'commentaire': ?comment,
        },
      );
    }

    if (saved is Map<String, dynamic> && saved['id'] != null) {
      await _syncAvis(
        filmId: (saved['id'] as num).toInt(),
        score: score,
        comment: comment,
      );
    }
  }

  @override
  Future<Rating?> getPersonalRating(int tmdbId, String mediaType) async {
    if (!_canCallBackend) return null;
    try {
      final existing = await _findFilm(tmdbId, mediaType);
      if (existing != null && existing['notePersonnelle'] != null) {
        return Rating(
          id: (existing['id'] as num?)?.toInt(),
          tmdbId: tmdbId,
          mediaType: mediaType,
          score: (existing['notePersonnelle'] as num).toDouble(),
          comment: existing['commentaire']?.toString(),
        );
      }
    } catch (_) {}
    return null;
  }

  @override
  Future<bool> isFavorite(int tmdbId, String mediaType) async {
    final list = await getFavorites();
    return list.any((f) => f.tmdbId == tmdbId && f.mediaType == mediaType);
  }

  @override
  Future<bool> isInWatchlist(int tmdbId, String mediaType) async {
    final list = await getWatchlist();
    return list.any((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  @override
  Future<bool> isWatching(int tmdbId, String mediaType) async {
    final list = await getWatching();
    return list.any((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }

  @override
  Future<bool> isWatched(int tmdbId, String mediaType) async {
    final list = await getWatchedHistory();
    return list.any((w) => w.tmdbId == tmdbId && w.mediaType == mediaType);
  }
}
