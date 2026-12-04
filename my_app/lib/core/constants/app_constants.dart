class AppConstants {
  AppConstants._();

  static const String appName = 'CinéTrack';
  static const String appTagline = 'Votre univers films & séries';

  // Configuration Backend Spring Boot
  // 10.0.2.2 pour émulateur Android (pointe vers le localhost du PC)
  // Pour un smartphone physique, remplacer par l'IP locale du PC (ex: http://192.168.1.50:8081/api)
  static const String defaultBaseUrl = 'http://10.0.2.2:8081/api';

  // URLs images TMDB
  static const String tmdbImageBaseW500 = 'https://image.tmdb.org/t/p/w500';
  static const String tmdbImageBaseOriginal = 'https://image.tmdb.org/t/p/original';

  // Dimensions & Rayons de bordure
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 14.0;
  static const double borderRadiusLarge = 20.0;
  static const double defaultPadding = 16.0;

  // Animations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
}
