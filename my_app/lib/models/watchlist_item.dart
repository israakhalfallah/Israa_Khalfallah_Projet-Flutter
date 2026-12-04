class WatchlistItem {
  final int? id;
  final int? userId;
  final int tmdbId;
  final String mediaType;
  final String title;
  final String? posterPath;
  final double voteAverage;
  final DateTime addedAt;

  WatchlistItem({
    this.id,
    this.userId,
    required this.tmdbId,
    required this.mediaType,
    required this.title,
    this.posterPath,
    this.voteAverage = 0.0,
    DateTime? addedAt,
  }) : addedAt = addedAt ?? DateTime.now();

  String get fullPosterUrl {
    if (posterPath == null || posterPath!.isEmpty) return '';
    if (posterPath!.startsWith('http')) return posterPath!;
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'tmdbId': tmdbId,
      'mediaType': mediaType,
      'title': title,
      'posterPath': posterPath,
      'voteAverage': voteAverage,
      'addedAt': addedAt.toIso8601String(),
    };
  }

  factory WatchlistItem.fromJson(Map<String, dynamic> json) {
    return WatchlistItem(
      id: json['id'],
      userId: json['userId'],
      tmdbId: json['tmdbId'] ?? 0,
      mediaType: json['mediaType'] ?? 'movie',
      title: json['title'] ?? '',
      posterPath: json['posterPath'],
      voteAverage: (json['voteAverage'] ?? 0.0).toDouble(),
      addedAt: json['addedAt'] != null
          ? DateTime.tryParse(json['addedAt']) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
