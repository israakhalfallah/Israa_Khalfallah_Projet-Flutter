import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/features/details/screens/details_screen.dart';
import 'package:mobile/features/home/providers/media_provider.dart';
import 'package:mobile/features/watchlist/providers/watchlist_provider.dart';
import 'package:mobile/models/movie.dart';
import 'package:mobile/repositories/mock/mock_movie_repository.dart';
import 'package:mobile/repositories/mock/mock_watchlist_repository.dart';
import 'package:provider/provider.dart';

void main() {
  group('Tests Accueil et Détails', () {
    test('MediaProvider chargement des sections accueil', () async {
      final repo = MockMovieRepository();
      final provider = MediaProvider(movieRepository: repo);

      expect(provider.trending.isEmpty, true);
      await provider.loadHomeData();

      expect(provider.trending.isNotEmpty, true);
      expect(provider.popularMovies.isNotEmpty, true);
      expect(provider.popularTvShows.isNotEmpty, true);
      expect(provider.topRatedMovies.isNotEmpty, true);
      expect(provider.heroTrendingItem, isNotNull);
    });

    test('WatchlistProvider interactions', () async {
      final repo = MockWatchlistRepository();
      final provider = WatchlistProvider(watchlistRepository: repo);

      await provider.loadAll();
      expect(provider.favorites.isNotEmpty, true);
      expect(provider.watchlist.isNotEmpty, true);

      const testMovie = Movie(
        tmdbId: 12345,
        title: 'Film Unique',
        voteAverage: 8.5,
      );

      expect(provider.isFavorite(12345, 'movie'), false);
      await provider.toggleFavorite(testMovie);
      expect(provider.isFavorite(12345, 'movie'), true);
      await provider.toggleFavorite(testMovie);
      expect(provider.isFavorite(12345, 'movie'), false);
    });

    testWidgets('DetailsScreen affiche correctement les détails du film', (WidgetTester tester) async {
      final watchlistProvider = WatchlistProvider(watchlistRepository: MockWatchlistRepository());
      await watchlistProvider.loadAll();

      const movie = Movie(
        tmdbId: 27205,
        title: 'Inception',
        overview: 'Dom Cobb est un voleur expérimenté.',
        voteAverage: 8.4,
        voteCount: 35000,
        releaseDate: '2010-07-16',
        genres: ['Action', 'Science-Fiction'],
        runtimeMinutes: 148,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider.value(
            value: watchlistProvider,
            child: const DetailsScreen(item: movie),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Inception'), findsOneWidget);
      expect(find.text('Dom Cobb est un voleur expérimenté.'), findsOneWidget);
      expect(find.text('2h 28m'), findsOneWidget);
      expect(find.text('Action'), findsOneWidget);
      expect(find.text('Science-Fiction'), findsOneWidget);
      expect(find.text('À regarder'), findsOneWidget);
    });
  });
}
