class MediaItem {
  final int tmdbId;
  final String title;
  final String mediaType; // "movie" ou "tv"
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final int voteCount;
  final String? releaseDate;
  final List<String> genres;

  const MediaItem({
    required this.tmdbId,
    required this.title,
    required this.mediaType,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.voteAverage = 0.0,
    this.voteCount = 0,
    this.releaseDate,
    this.genres = const [],
  });

  bool get isMovie => mediaType == 'movie';
  bool get isTvShow => mediaType == 'tv';

  String get fullPosterUrl {
    if (posterPath == null || posterPath!.isEmpty) {
      return '';
    }
    if (posterPath!.startsWith('http')) return posterPath!;
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  String get fullBackdropUrl {
    if (backdropPath == null || backdropPath!.isEmpty) {
      return fullPosterUrl;
    }
    if (backdropPath!.startsWith('http')) return backdropPath!;
    return 'https://image.tmdb.org/t/p/original$backdropPath';
  }

  String get formattedYear {
    if (releaseDate == null || releaseDate!.isEmpty) return '';
    try {
      return DateTime.parse(releaseDate!).year.toString();
    } catch (_) {
      if (releaseDate!.length >= 4) return releaseDate!.substring(0, 4);
      return releaseDate!;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'tmdbId': tmdbId,
      'title': title,
      'mediaType': mediaType,
      'overview': overview,
      'posterPath': posterPath,
      'backdropPath': backdropPath,
      'voteAverage': voteAverage,
      'voteCount': voteCount,
      'releaseDate': releaseDate,
      'genres': genres,
    };
  }

  factory MediaItem.fromJson(Map<String, dynamic> json) {
    return MediaItem(
      tmdbId: json['tmdbId'] ?? json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? '',
      mediaType: json['mediaType'] ?? (json['title'] != null ? 'movie' : 'tv'),
      overview: json['overview'],
      posterPath: json['posterPath'] ?? json['poster_path'],
      backdropPath: json['backdropPath'] ?? json['backdrop_path'],
      voteAverage: (json['voteAverage'] ?? json['vote_average'] ?? 0.0).toDouble(),
      voteCount: json['voteCount'] ?? json['vote_count'] ?? 0,
      releaseDate: json['releaseDate'] ?? json['release_date'] ?? json['first_air_date'],
      genres: json['genres'] != null ? List<String>.from(json['genres']) : [],
    );
  }
}
