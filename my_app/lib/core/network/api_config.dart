import 'package:flutter/foundation.dart' show kIsWeb;

class ApiConfig {
  ApiConfig._();

  // false = connecte au backend Spring Boot cinema-infinity (port 8081)
  // true  = donnees fictives en memoire (mode demo sans backend)
  static bool useMockData = false;

  // Detection automatique selon la plateforme :
  //   Chrome / Windows Desktop  → http://localhost:8081/api
  //   Emulateur Android         → http://10.0.2.2:8081/api
  //   Smartphone physique       → mettre manuellement l'IP locale du PC
  static String get baseUrl {
    if (_customBaseUrl != null) return _customBaseUrl!;
    if (kIsWeb) return 'http://localhost:8081/api';
    return 'http://10.0.2.2:8081/api';
  }

  static String? _customBaseUrl;

  static const Duration timeout = Duration(seconds: 10);

  static const String authLogin    = '/auth/login';
  static const String authRegister = '/auth/register';
  static const String authProfile  = '/auth/profile';

  static const String moviesTrending = '/movies/trending';
  static const String moviesPopular  = '/movies/popular';
  static const String moviesTopRated = '/movies/top-rated';
  static const String tvPopular      = '/tv/popular';
  static const String search         = '/search';

  static const String films      = '/films';
  static const String avis       = '/avis';
  static const String watchlist  = '/watchlist';
  static const String watching   = '/watching';
  static const String favorites  = '/favorites';
  static const String history    = '/history';
  static const String ratings    = '/ratings';

  static void setBaseUrl(String url) {
    if (url.trim().isNotEmpty) {
      String cleaned = url.trim();
      if (cleaned.endsWith('/')) {
        cleaned = cleaned.substring(0, cleaned.length - 1);
      }
      _customBaseUrl = cleaned;
    }
  }

  static void setMockMode(bool enableMock) {
    useMockData = enableMock;
  }
}
