import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_constants.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/home/providers/media_provider.dart';
import 'features/search/providers/search_provider.dart';
import 'features/watchlist/providers/watchlist_provider.dart';
import 'repositories/repository_factory.dart';

class CineTrackApp extends StatelessWidget {
  final String initialRoute;

  const CineTrackApp({
    super.key,
    this.initialRoute = AppRoutes.splash,
  });

  @override
  Widget build(BuildContext context) {
    final movieRepository = RepositoryFactory.createMovieRepository();
    final watchlistRepository = RepositoryFactory.createWatchlistRepository();
    final userRepository = RepositoryFactory.createUserRepository();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(
          create: (_) => AuthProvider(userRepository: userRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => MediaProvider(movieRepository: movieRepository)..loadHomeData(),
        ),
        ChangeNotifierProvider(
          create: (_) => SearchProvider(movieRepository: movieRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => WatchlistProvider(watchlistRepository: watchlistRepository)..loadAll(),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            initialRoute: initialRoute,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
