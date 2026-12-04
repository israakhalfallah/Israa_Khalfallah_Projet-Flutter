import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/models/movie.dart';
import 'package:mobile/models/tv_show.dart';
import 'package:mobile/models/user.dart';
import 'package:mobile/models/rating.dart';

void main() {
  group('Tests des Modèles CinéTrack', () {
    test('Movie sérialisation et calcul de durée', () {
      final movie = Movie(
        tmdbId: 27205,
        title: 'Inception',
        overview: 'Un voleur infiltre les rêves.',
        posterPath: '/edv5CZvWj09upOsy2Y6IwDhK8bt.jpg',
        voteAverage: 8.4,
        releaseDate: '2010-07-16',
        genres: ['Action', 'Sci-Fi'],
        runtimeMinutes: 148,
      );

      expect(movie.mediaType, 'movie');
      expect(movie.isMovie, true);
      expect(movie.isTvShow, false);
      expect(movie.formattedRuntime, '2h 28m');
      expect(movie.formattedYear, '2010');

      final json = movie.toJson();
      expect(json['tmdbId'], 27205);
      expect(json['runtimeMinutes'], 148);

      final deserialized = Movie.fromJson(json);
      expect(deserialized.title, 'Inception');
      expect(deserialized.tmdbId, 27205);
    });

    test('TvShow sérialisation et affichage des saisons', () {
      final show = TvShow(
        tmdbId: 1396,
        title: 'Breaking Bad',
        overview: 'Un professeur de chimie bascule.',
        posterPath: '/ztkUQFLlC19CCMYHW9o1zWhJRNq.jpg',
        voteAverage: 8.9,
        releaseDate: '2008-01-20',
        genres: ['Drame', 'Crime'],
        numberOfSeasons: 5,
        numberOfEpisodes: 62,
      );

      expect(show.mediaType, 'tv');
      expect(show.isTvShow, true);
      expect(show.isMovie, false);
      expect(show.formattedSeasons, '5 Saisons');
      expect(show.formattedYear, '2008');

      final json = show.toJson();
      final deserialized = TvShow.fromJson(json);
      expect(deserialized.title, 'Breaking Bad');
      expect(deserialized.numberOfSeasons, 5);
    });

    test('User copyWith et sérialisation', () {
      const user = User(
        id: 1,
        name: 'Sophie Martin',
        email: 'sophie@cinetrack.fr',
      );

      final updated = user.copyWith(name: 'Sophie Bernard');
      expect(updated.name, 'Sophie Bernard');
      expect(updated.email, 'sophie@cinetrack.fr');
    });

    test('Rating sérialisation', () {
      final rating = Rating(
        tmdbId: 27205,
        mediaType: 'movie',
        score: 9.5,
        comment: 'Excellent film',
      );

      expect(rating.score, 9.5);
      final json = rating.toJson();
      final parsed = Rating.fromJson(json);
      expect(parsed.score, 9.5);
      expect(parsed.comment, 'Excellent film');
    });
  });
}
