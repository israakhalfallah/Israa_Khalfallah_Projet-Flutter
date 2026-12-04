import 'media_item.dart';

class TvShow extends MediaItem {
  final int numberOfSeasons;
  final int numberOfEpisodes;

  const TvShow({
    required super.tmdbId,
    required super.title,
    super.overview,
    super.posterPath,
    super.backdropPath,
    super.voteAverage,
    super.voteCount,
    super.releaseDate,
    super.genres,
    this.numberOfSeasons = 1,
    this.numberOfEpisodes = 0,
  }) : super(mediaType: 'tv');

  String get formattedSeasons {
    if (numberOfSeasons <= 1) return '1 Saison';
    return '$numberOfSeasons Saisons';
  }

  @override
  Map<String, dynamic> toJson() {
    final map = super.toJson();
    map['numberOfSeasons'] = numberOfSeasons;
    map['numberOfEpisodes'] = numberOfEpisodes;
    return map;
  }

  factory TvShow.fromJson(Map<String, dynamic> json) {
    return TvShow(
      tmdbId: json['tmdbId'] ?? json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? '',
      overview: json['overview'],
      posterPath: json['posterPath'] ?? json['poster_path'],
      backdropPath: json['backdropPath'] ?? json['backdrop_path'],
      voteAverage: (json['voteAverage'] ?? json['vote_average'] ?? 0.0).toDouble(),
      voteCount: json['voteCount'] ?? json['vote_count'] ?? 0,
      releaseDate: json['releaseDate'] ?? json['first_air_date'],
      genres: json['genres'] != null ? List<String>.from(json['genres']) : [],
      numberOfSeasons: json['numberOfSeasons'] ?? json['number_of_seasons'] ?? 1,
      numberOfEpisodes: json['numberOfEpisodes'] ?? json['number_of_episodes'] ?? 0,
    );
  }
}
