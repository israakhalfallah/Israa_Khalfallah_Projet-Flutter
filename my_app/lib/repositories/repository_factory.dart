import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../core/network/api_client.dart';
import '../core/network/api_config.dart';
import '../firebase_options.dart';
import 'firebase/firebase_user_repository.dart';
import 'mock/mock_movie_repository.dart';
import 'mock/mock_user_repository.dart';
import 'mock/mock_watchlist_repository.dart';
import 'movie_repository.dart';
import 'rest/rest_watchlist_repository.dart';
import 'user_repository.dart';
import 'watchlist_repository.dart';

class RepositoryFactory {
  static final ApiClient _apiClient = ApiClient();

  static final MockMovieRepository _mockMovieRepo = MockMovieRepository();
  static final MockWatchlistRepository _mockWatchlistRepo = MockWatchlistRepository();
  static final MockUserRepository _mockUserRepo = MockUserRepository();

  static bool get _useLiveArchitecture =>
      DefaultFirebaseOptions.isConfigured && !ApiConfig.useMockData;

  static void _configureFirebaseTokenProvider() {
    _apiClient.setTokenProvider(() async {
      try {
        return await fb.FirebaseAuth.instance.currentUser?.getIdToken();
      } catch (_) {
        return null;
      }
    });
  }

  static MovieRepository createMovieRepository() {
    return _mockMovieRepo;
  }

  static WatchlistRepository createWatchlistRepository() {
    if (_useLiveArchitecture) {
      _configureFirebaseTokenProvider();
      return RestWatchlistRepository(
        apiClient: _apiClient,
        isAuthenticated: () {
          try {
            return fb.FirebaseAuth.instance.currentUser != null;
          } catch (_) {
            return false;
          }
        },
      );
    }
    return _mockWatchlistRepo;
  }

  static UserRepository createUserRepository() {
    if (_useLiveArchitecture) {
      _configureFirebaseTokenProvider();
      return FirebaseUserRepository(apiClient: _apiClient);
    }
    return _mockUserRepo;
  }

  static ApiClient get apiClient => _apiClient;
}
