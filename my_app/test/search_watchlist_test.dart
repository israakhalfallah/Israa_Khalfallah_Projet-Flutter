import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/features/search/providers/search_provider.dart';
import 'package:mobile/features/search/screens/search_screen.dart';
import 'package:mobile/features/watchlist/providers/watchlist_provider.dart';
import 'package:mobile/features/watchlist/screens/watchlist_screen.dart';
import 'package:mobile/repositories/mock/mock_movie_repository.dart';
import 'package:mobile/repositories/mock/mock_watchlist_repository.dart';
import 'package:provider/provider.dart';

void main() {
  group('Tests Recherche et Ma Liste', () {
    test('SearchProvider recherche et filtrage par type', () async {
      final repo = MockMovieRepository();
      final provider = SearchProvider(movieRepository: repo);

      // Recherche globale
      await provider.search('Inception');
      expect(provider.results.isNotEmpty, true);
      expect(provider.results.first.title, 'Inception');

      // Filtrage film
      provider.setFilter('movie');
      expect(provider.selectedFilter, 'movie');
      await provider.search('Dune');
      expect(provider.results.every((item) => item.isMovie), true);

      // Filtrage série
      provider.setFilter('tv');
      expect(provider.selectedFilter, 'tv');
      await provider.search('Bad');
      expect(provider.results.every((item) => item.isTvShow), true);

      // Reset
      provider.clear();
      expect(provider.results.isEmpty, true);
      expect(provider.hasSearched, false);
    });

    testWidgets('SearchScreen affichage de la barre et des filtres', (WidgetTester tester) async {
      final searchProvider = SearchProvider(movieRepository: MockMovieRepository());

      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider.value(
            value: searchProvider,
            child: const SearchScreen(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Recherche'), findsOneWidget);
      expect(find.text('Tous'), findsOneWidget);
      expect(find.text('Films'), findsOneWidget);
      expect(find.text('Séries'), findsOneWidget);
      expect(find.text('Explorez le catalogue'), findsOneWidget);
    });

    testWidgets('WatchlistScreen affichage des 3 onglets et des éléments', (WidgetTester tester) async {
      final watchlistProvider = WatchlistProvider(watchlistRepository: MockWatchlistRepository());
      await watchlistProvider.loadAll();

      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider.value(
            value: watchlistProvider,
            child: const WatchlistScreen(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Ma Liste'), findsOneWidget);
      expect(find.textContaining('Favoris'), findsOneWidget);
      expect(find.textContaining('À voir'), findsOneWidget);
      expect(find.textContaining('En cours'), findsOneWidget);
      expect(find.textContaining('Vus'), findsOneWidget);
      expect(find.text('Inception'), findsOneWidget);
    });
  });
}
