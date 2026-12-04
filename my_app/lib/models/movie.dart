import 'media_item.dart';

class Movie extends MediaItem {
  final int? runtimeMinutes;

  const Movie({
    required super.tmdbId,
    required super.title,
    super.overview,
    super.posterPath,
    super.backdropPath,
    super.voteAverage,
    super.voteCount,
    super.releaseDate,
    super.genres,
    this.runtimeMinutes,
  }) : super(mediaType: 'movie');

  String get formattedRuntime {
    if (runtimeMinutes == null || runtimeMinutes! <= 0) return '';
    final hours = runtimeMinutes! ~/ 60;
    final minutes = runtimeMinutes! % 60;
    if (hours > 0) {
      return '${hours}h ${minutes.toString().padLeft(2, '0')}m';
    }
    return '${minutes}m';
  }

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['runtimeMinutes'] = runtimeMinutes;
    return map;
  }

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      tmdbId: json['tmdbId'] ?? json['id'] ?? 0,
      title: json['title'] ?? '',
      overview: json['overview'],
      posterPath: json['posterPath'] ?? json['poster_path'],
      backdropPath: json['backdropPath'] ?? json['backdrop_path'],
      voteAverage: (json['voteAverage'] ?? json['vote_average'] ?? 0.0).toDouble(),
      voteCount: json['voteCount'] ?? json['vote_count'] ?? 0,
      releaseDate: json['releaseDate'] ?? json['release_date'],
      genres: json['genres'] != null ? List<String>.from(json['genres']) : [],
      runtimeMinutes: json['runtimeMinutes'] ?? json['runtime'],
    );
  }
}
