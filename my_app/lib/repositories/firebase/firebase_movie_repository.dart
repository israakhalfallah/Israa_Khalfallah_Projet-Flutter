import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/media_item.dart';
import '../../models/movie.dart';
import '../../models/tv_show.dart';
import '../mock/mock_movie_repository.dart';
import '../movie_repository.dart';

class FirebaseMovieRepository implements MovieRepository {
  final FirebaseFirestore _firestore;
  final MockMovieRepository _fallbackCatalog = MockMovieRepository();
  bool _hasSeededAttempt = false;

  FirebaseMovieRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<List<MediaItem>> _fetchAllFromFirestoreOrFallback() async {
    try {
      final snap = await _firestore.collection('media').get();
      if (snap.docs.isNotEmpty) {
        return snap.docs.map((doc) {
          final data = doc.data();
          final type = (data['mediaType'] ?? 'movie').toString();
          if (type == 'tv') {
            return TvShow.fromJson(data);
          }
          return Movie.fromJson(data);
        }).toList();
      }

      // Peuple automatiquement la collection Firestore 'media' au premier lancement
      if (!_hasSeededAttempt) {
        _hasSeededAttempt = true;
        final movies = await _fallbackCatalog.getPopularMovies();
        final shows = await _fallbackCatalog.getPopularTvShows();
        final initial = <MediaItem>[...movies, ...shows];
        final batch = _firestore.batch();
        for (final item in initial) {
          final docRef = _firestore
              .collection('media')
              .doc('${item.mediaType}_${item.tmdbId}');
          batch.set(docRef, item.toJson());
        }
        await batch.commit();
        return initial;
      }
    } catch (_) {
      // Fallback sécurisé vers le catalogue local TMDB si Firestore n'est pas joignable
    }

    final movies = await _fallbackCatalog.getPopularMovies();
    final shows = await _fallbackCatalog.getPopularTvShows();
    return [...movies, ...shows];
  }

  @override
  Future<List<MediaItem>> getTrendingMedia() async {
    final all = await _fetchAllFromFirestoreOrFallback();
    if (all.isEmpty) return _fallbackCatalog.getTrendingMedia();
    final sorted = List<MediaItem>.from(all)
      ..sort((a, b) => b.voteCount.compareTo(a.voteCount));
    return sorted.take(10).toList();
  }

  @override
  Future<List<Movie>> getPopularMovies() async {
    final all = await _fetchAllFromFirestoreOrFallback();
    final movies = all.whereType<Movie>().toList();
    if (movies.isEmpty) return _fallbackCatalog.getPopularMovies();
    return movies;
  }

  @override
  Future<List<TvShow>> getPopularTvShows() async {
    final all = await _fetchAllFromFirestoreOrFallback();
    final shows = all.whereType<TvShow>().toList();
    if (shows.isEmpty) return _fallbackCatalog.getPopularTvShows();
    return shows;
  }

  @override
  Future<List<Movie>> getTopRatedMovies() async {
    final movies = await getPopularMovies();
    final sorted = List<Movie>.from(movies)
      ..sort((a, b) => b.voteAverage.compareTo(a.voteAverage));
    return sorted;
  }

  @override
  Future<List<MediaItem>> search(String query, {String? mediaType}) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return [];

    final all = await _fetchAllFromFirestoreOrFallback();
    return all.where((item) {
      final matchesQuery = item.title.toLowerCase().contains(q) ||
          (item.overview != null && item.overview!.toLowerCase().contains(q)) ||
          item.genres.any((g) => g.toLowerCase().contains(q));

      if (mediaType == null || mediaType.isEmpty || mediaType == 'all') {
        return matchesQuery;
      }
      return matchesQuery && item.mediaType == mediaType;
    }).toList();
  }

  @override
  Future<MediaItem> getDetails(int tmdbId, String mediaType) async {
    final all = await _fetchAllFromFirestoreOrFallback();
    final found = all.where(
      (item) => item.tmdbId == tmdbId && item.mediaType == mediaType,
    );
    if (found.isNotEmpty) return found.first;
    return _fallbackCatalog.getDetails(tmdbId, mediaType);
  }
}