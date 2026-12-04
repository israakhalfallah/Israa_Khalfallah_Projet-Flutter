class Rating {
  final int? id;
  final int? userId;
  final int tmdbId;
  final String mediaType;
  final double score; // Ex: note sur 5 ou sur 10
  final String? comment;
  final DateTime ratedAt;

  Rating({
    this.id,
    this.userId,
    required this.tmdbId,
    required this.mediaType,
    required this.score,
    this.comment,
    DateTime? ratedAt,
  }) : ratedAt = ratedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'tmdbId': tmdbId,
      'mediaType': mediaType,
      'score': score,
      'comment': comment,
      'ratedAt': ratedAt.toIso8601String(),
    };
  }

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      id: json['id'],
      userId: json['userId'],
      tmdbId: json['tmdbId'] ?? 0,
      mediaType: json['mediaType'] ?? 'movie',
      score: (json['score'] ?? 0.0).toDouble(),
      comment: json['comment'],
      ratedAt: json['ratedAt'] != null
          ? DateTime.tryParse(json['ratedAt']) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
