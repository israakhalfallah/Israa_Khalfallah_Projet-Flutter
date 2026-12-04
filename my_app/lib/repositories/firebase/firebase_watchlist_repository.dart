import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../../models/favorite.dart';
import '../../models/media_item.dart';
import '../../models/rating.dart';
import '../../models/watched_history.dart';
import '../../models/watchlist_item.dart';
import '../mock/mock_watchlist_repository.dart';
import '../watchlist_repository.dart';

class FirebaseWatchlistRepository implements WatchlistRepository {
  final fb.FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final MockWatchlistRepository _guestFallback = MockWatchlistRepository();

  FirebaseWatchlistRepository({
    fb.FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? fb.FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  String? get _uid => _auth.currentUser?.uid;

  DocumentReference<Map<String, dynamic>>? get _userDoc {
    final uid = _uid;
    if (uid == null) return null;
    return _firestore.collection('users').doc(uid);
  }

  String _docId(int tmdbId, String mediaType) => '${mediaType}_$tmdbId';

  @override
  Future<List<WatchlistItem>> getWatchlist() async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.getWatchlist();

    final snap = await doc
        .collection('watchlist')
        .orderBy('addedAt', descending: true)
        .get();
    return snap.docs.map((d) => WatchlistItem.fromJson(d.data())).toList();
  }

  @override
  Future<List<WatchlistItem>> getWatching() async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.getWatching();

    final snap = await doc
        .collection('watching')
        .orderBy('addedAt', descending: true)
        .get();
    return snap.docs.map((d) => WatchlistItem.fromJson(d.data())).toList();
  }

  @override
  Future<List<Favorite>> getFavorites() async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.getFavorites();

    final snap = await doc
        .collection('favorites')
        .orderBy('addedAt', descending: true)
        .get();
    return snap.docs.map((d) => Favorite.fromJson(d.data())).toList();
  }

  @override
  Future<List<WatchedHistory>> getWatchedHistory() async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.getWatchedHistory();

    final snap = await doc
        .collection('watched')
        .orderBy('watchedAt', descending: true)
        .get();
    return snap.docs.map((d) => WatchedHistory.fromJson(d.data())).toList();
  }

  @override
  Future<void> addToWatchlist(MediaItem item) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.addToWatchlist(item);

    final id = _docId(item.tmdbId, item.mediaType);
    await doc.collection('watching').doc(id).delete();
    await doc.collection('watchlist').doc(id).set(
          WatchlistItem(
            id: item.tmdbId,
            tmdbId: item.tmdbId,
            mediaType: item.mediaType,
            title: item.title,
            posterPath: item.posterPath,
            voteAverage: item.voteAverage,
          ).toJson(),
        );
  }

  @override
  Future<void> removeFromWatchlist(int tmdbId, String mediaType) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.removeFromWatchlist(tmdbId, mediaType);

    await doc.collection('watchlist').doc(_docId(tmdbId, mediaType)).delete();
  }

  @override
  Future<void> addToWatching(MediaItem item) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.addToWatching(item);

    final id = _docId(item.tmdbId, item.mediaType);
    await doc.collection('watchlist').doc(id).delete();
    await doc.collection('watching').doc(id).set(
          WatchlistItem(
            id: item.tmdbId,
            tmdbId: item.tmdbId,
            mediaType: item.mediaType,
            title: item.title,
            posterPath: item.posterPath,
            voteAverage: item.voteAverage,
          ).toJson(),
        );
  }

  @override
  Future<void> removeFromWatching(int tmdbId, String mediaType) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.removeFromWatching(tmdbId, mediaType);

    await doc.collection('watching').doc(_docId(tmdbId, mediaType)).delete();
  }

  @override
  Future<void> toggleFavorite(MediaItem item) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.toggleFavorite(item);

    final ref = doc.collection('favorites').doc(_docId(item.tmdbId, item.mediaType));
    final existing = await ref.get();
    if (existing.exists) {
      await ref.delete();
    } else {
      await ref.set(
        Favorite(
          id: item.tmdbId,
          tmdbId: item.tmdbId,
          mediaType: item.mediaType,
          title: item.title,
          posterPath: item.posterPath,
          voteAverage: item.voteAverage,
        ).toJson(),
      );
    }
  }

  @override
  Future<void> markAsWatched(MediaItem item, {double? personalRating}) async {
    final doc = _userDoc;
    if (doc == null) {
      return _guestFallback.markAsWatched(item, personalRating: personalRating);
    }

    final id = _docId(item.tmdbId, item.mediaType);
    await doc.collection('watchlist').doc(id).delete();
    await doc.collection('watching').doc(id).delete();

    await doc.collection('watched').doc(id).set(
          WatchedHistory(
            id: item.tmdbId,
            tmdbId: item.tmdbId,
            mediaType: item.mediaType,
            title: item.title,
            posterPath: item.posterPath,
            personalRating: personalRating,
          ).toJson(),
        );

    if (personalRating != null) {
      await rateMedia(item.tmdbId, item.mediaType, personalRating);
    }
  }

  @override
  Future<void> removeFromWatched(int tmdbId, String mediaType) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.removeFromWatched(tmdbId, mediaType);

    await doc.collection('watched').doc(_docId(tmdbId, mediaType)).delete();
  }

  @override
  Future<void> rateMedia(int tmdbId, String mediaType, double score, {String? comment}) async {
    final doc = _userDoc;
    if (doc == null) {
      return _guestFallback.rateMedia(tmdbId, mediaType, score, comment: comment);
    }

    final id = _docId(tmdbId, mediaType);
    await doc.collection('ratings').doc(id).set(
          Rating(
            id: tmdbId,
            tmdbId: tmdbId,
            mediaType: mediaType,
            score: score,
            comment: comment,
          ).toJson(),
        );

    final watchedRef = doc.collection('watched').doc(id);
    final watchedDoc = await watchedRef.get();
    if (watchedDoc.exists) {
      await watchedRef.update({'personalRating': score});
    }
  }

  @override
  Future<Rating?> getPersonalRating(int tmdbId, String mediaType) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.getPersonalRating(tmdbId, mediaType);

    final snap = await doc.collection('ratings').doc(_docId(tmdbId, mediaType)).get();
    if (snap.exists && snap.data() != null) {
      return Rating.fromJson(snap.data()!);
    }
    return null;
  }

  @override
  Future<bool> isFavorite(int tmdbId, String mediaType) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.isFavorite(tmdbId, mediaType);

    final snap = await doc.collection('favorites').doc(_docId(tmdbId, mediaType)).get();
    return snap.exists;
  }

  @override
  Future<bool> isInWatchlist(int tmdbId, String mediaType) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.isInWatchlist(tmdbId, mediaType);

    final snap = await doc.collection('watchlist').doc(_docId(tmdbId, mediaType)).get();
    return snap.exists;
  }

  @override
  Future<bool> isWatching(int tmdbId, String mediaType) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.isWatching(tmdbId, mediaType);

    final snap = await doc.collection('watching').doc(_docId(tmdbId, mediaType)).get();
    return snap.exists;
  }

  @override
  Future<bool> isWatched(int tmdbId, String mediaType) async {
    final doc = _userDoc;
    if (doc == null) return _guestFallback.isWatched(tmdbId, mediaType);

    final snap = await doc.collection('watched').doc(_docId(tmdbId, mediaType)).get();
    return snap.exists;
  }
}