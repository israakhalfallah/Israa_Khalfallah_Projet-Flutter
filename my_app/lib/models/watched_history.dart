class WatchedHistory {
  final int? id;
  final int? userId;
  final int tmdbId;
  final String mediaType;
  final String title;
  final String? posterPath;
  final double? personalRating;
  final DateTime watchedAt;

  WatchedHistory({
    this.id,
    this.userId,
    required this.tmdbId,
    required this.mediaType,
    required this.title,
    this.posterPath,
    this.personalRating,
    DateTime? watchedAt,
  }) : watchedAt = watchedAt ?? DateTime.now();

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
      'personalRating': personalRating,
      'watchedAt': watchedAt.toIso8601String(),
    };
  }

  factory WatchedHistory.fromJson(Map<String, dynamic> json) {
    return WatchedHistory(
      id: json['id'],
      userId: json['userId'],
      tmdbId: json['tmdbId'] ?? 0,
      mediaType: json['mediaType'] ?? 'movie',
      title: json['title'] ?? '',
      posterPath: json['posterPath'],
      personalRating: json['personalRating'] != null
          ? (json['personalRating'] as num).toDouble()
          : null,
      watchedAt: json['watchedAt'] != null
          ? DateTime.tryParse(json['watchedAt']) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
