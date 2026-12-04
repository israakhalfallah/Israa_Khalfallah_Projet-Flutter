import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/models/media_item.dart';
import 'package:mobile/repositories/mock/mock_movie_repository.dart';
import 'package:mobile/repositories/mock/mock_user_repository.dart';
import 'package:mobile/repositories/mock/mock_watchlist_repository.dart';

void main() {
  group('Tests des Repositories Mockés CinéTrack', () {
    late MockMovieRepository movieRepo;
    late MockWatchlistRepository watchlistRepo;
    late MockUserRepository userRepo;

    setUp(() {
      movieRepo = MockMovieRepository();
      watchlistRepo = MockWatchlistRepository();
      userRepo = MockUserRepository();
    });

    test('MockMovieRepository retourne les données attendues', () async {
      final trending = await movieRepo.getTrendingMedia();
      expect(trending.isNotEmpty, true);

      final movies = await movieRepo.getPopularMovies();
      expect(movies.isNotEmpty, true);
      expect(movies.first.isMovie, true);

      final shows = await movieRepo.getPopularTvShows();
      expect(shows.isNotEmpty, true);
      expect(shows.first.isTvShow, true);

      final searchResults = await movieRepo.search('Dune');
      expect(searchResults.isNotEmpty, true);
      expect(searchResults.any((m) => m.title.contains('Dune')), true);
    });

    test('MockWatchlistRepository gestion des listes et notes', () async {
      final initialWatchlist = await watchlistRepo.getWatchlist();
      expect(initialWatchlist.length, 2);

      const newItem = MediaItem(
        tmdbId: 99999,
        title: 'Film Test',
        mediaType: 'movie',
      );

      // Ajout à la watchlist
      await watchlistRepo.addToWatchlist(newItem);
      final inWatchlist = await watchlistRepo.isInWatchlist(99999, 'movie');
      expect(inWatchlist, true);

      // Passage vers En cours (doit retirer de À voir)
      await watchlistRepo.addToWatching(newItem);
      expect(await watchlistRepo.isWatching(99999, 'movie'), true);
      expect(await watchlistRepo.isInWatchlist(99999, 'movie'), false);

      // Marquer comme vu avec une note (doit retirer de En cours)
      await watchlistRepo.markAsWatched(newItem, personalRating: 9.0);
      final isWatched = await watchlistRepo.isWatched(99999, 'movie');
      expect(isWatched, true);
      expect(await watchlistRepo.isWatching(99999, 'movie'), false);

      // Doit avoir été retiré de la watchlist
      final stillInWatchlist = await watchlistRepo.isInWatchlist(99999, 'movie');
      expect(stillInWatchlist, false);

      // La note a bien été enregistrée
      final rating = await watchlistRepo.getPersonalRating(99999, 'movie');
      expect(rating?.score, 9.0);
    });

    test('MockUserRepository gestion de connexion et profil', () async {
      final currentUser = await userRepo.getCurrentUser();
      expect(currentUser, isNotNull);

      // Test validation email
      expect(
        () => userRepo.login('invalide', '123456'),
        throwsException,
      );

      // Connexion valide
      final loggedIn = await userRepo.login('etudiant@universite.fr', 'secret123');
      expect(loggedIn.email, 'etudiant@universite.fr');

      // Déconnexion
      await userRepo.logout();
      final afterLogout = await userRepo.getCurrentUser();
      expect(afterLogout, isNull);
    });
  });
}
