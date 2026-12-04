import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/features/auth/providers/auth_provider.dart';
import 'package:mobile/features/profile/screens/profile_screen.dart';
import 'package:mobile/features/statistics/screens/statistics_screen.dart';
import 'package:mobile/features/watchlist/providers/watchlist_provider.dart';
import 'package:mobile/repositories/mock/mock_user_repository.dart';
import 'package:mobile/repositories/mock/mock_watchlist_repository.dart';
import 'package:provider/provider.dart';

void main() {
  group('Tests Statistiques et Profil', () {
    test('Calculs statistiques WatchlistProvider', () async {
      final repo = MockWatchlistRepository();
      final provider = WatchlistProvider(watchlistRepository: repo);
      await provider.loadAll();

      expect(provider.watchedMoviesCount, 1);
      expect(provider.watchedShowsCount, 1);
      expect(provider.favoritesCount, 2);
      expect(provider.watchlistCount, 2);
      expect(provider.averagePersonalRating, 9.3); // (9.5 + 9.0) / 2 = 9.25 => 9.3
    });

    testWidgets('StatisticsScreen rendu des cartes de métriques', (WidgetTester tester) async {
      final watchlistProvider = WatchlistProvider(watchlistRepository: MockWatchlistRepository());
      await watchlistProvider.loadAll();

      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider.value(
            value: watchlistProvider,
            child: const StatisticsScreen(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Statistiques'), findsOneWidget);
      expect(find.text('Films vus'), findsOneWidget);
      expect(find.text('Séries suivies'), findsOneWidget);
      expect(find.text('Favoris'), findsOneWidget);
      expect(find.text('À regarder'), findsOneWidget);
      expect(find.text('Moyenne de vos notes'), findsOneWidget);
    });

    testWidgets('ProfileScreen affichage des informations et préférences', (WidgetTester tester) async {
      final authProvider = AuthProvider(userRepository: MockUserRepository());
      await authProvider.checkAuthStatus();

      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider.value(
            value: authProvider,
            child: const ProfileScreen(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Profil'), findsOneWidget);
      expect(find.text('Alexandre Dupont'), findsOneWidget);
      expect(find.text('alexandre.dupont@cinetrack.fr'), findsOneWidget);
      expect(find.text('Thème de l''interface'), findsOneWidget);
      expect(find.text('Se déconnecter'), findsOneWidget);
    });
  });
}
