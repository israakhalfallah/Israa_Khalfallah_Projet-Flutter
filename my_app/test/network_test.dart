import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mobile/core/network/api_client.dart';
import 'package:mobile/core/network/api_config.dart';
import 'package:mobile/core/network/api_exceptions.dart';
import 'package:mobile/models/movie.dart';
import 'package:mobile/repositories/rest/rest_movie_repository.dart';
import 'package:mobile/repositories/rest/rest_watchlist_repository.dart';

void main() {
  group('Tests Couche Réseau REST & Exceptions', () {
    test('ApiConfig configuration des URLs', () {
      ApiConfig.setBaseUrl('http://192.168.1.100:8081/api/');
      expect(ApiConfig.baseUrl, 'http://192.168.1.100:8081/api');

      ApiConfig.setMockMode(false);
      expect(ApiConfig.useMockData, false);

      ApiConfig.setMockMode(true);
      expect(ApiConfig.useMockData, true);
    });

    test('ApiClient GET et POST avec succès 200/201', () async {
      final mockHttpClient = MockClient((request) async {
        if (request.url.path.endsWith('/movies/trending')) {
          return http.Response(
            jsonEncode([
              {'tmdbId': 101, 'title': 'Film REST', 'mediaType': 'movie', 'voteAverage': 8.0}
            ]),
            200,
            headers: {'content-type': 'application/json'},
          );
        }
        if (request.url.path.endsWith('/auth/login')) {
          return http.Response(
            jsonEncode({'token': 'jwt_fake_token_123', 'user': {'id': 1, 'name': 'Jean', 'email': 'jean@test.com'}}),
            200,
            headers: {'content-type': 'application/json'},
          );
        }
        return http.Response('Not Found', 404);
      });

      final apiClient = ApiClient(client: mockHttpClient);

      final result = await apiClient.get('/movies/trending');
      expect(result is List, true);
      expect((result as List).first['title'], 'Film REST');

      final loginRes = await apiClient.post('/auth/login', body: {'email': 'jean@test.com', 'password': 'pass'});
      expect(loginRes['token'], 'jwt_fake_token_123');
    });

    test('ApiClient gestion des erreurs HTTP 401, 404, 500', () async {
      final mockHttpClient = MockClient((request) async {
        if (request.url.path.endsWith('/unauthorized')) {
          return http.Response(jsonEncode({'message': 'Non autorisé'}), 401);
        }
        if (request.url.path.endsWith('/notfound')) {
          return http.Response(jsonEncode({'message': 'Contenu introuvable'}), 404);
        }
        if (request.url.path.endsWith('/servererror')) {
          return http.Response(jsonEncode({'message': 'Erreur serveur'}), 500);
        }
        return http.Response('OK', 200);
      });

      final apiClient = ApiClient(client: mockHttpClient);

      expect(
        () => apiClient.get('/unauthorized'),
        throwsA(isA<UnauthorizedException>()),
      );

      expect(
        () => apiClient.get('/notfound'),
        throwsA(isA<NotFoundException>()),
      );

      expect(
        () => apiClient.get('/servererror'),
        throwsA(isA<ServerException>()),
      );
    });

    test('RestMovieRepository désérialisation des données API', () async {
      final mockHttpClient = MockClient((request) async {
        if (request.url.path.endsWith('/movies/trending')) {
          return http.Response(
            jsonEncode([
              {
                'tmdbId': 999,
                'title': 'Dune REST',
                'mediaType': 'movie',
                'voteAverage': 8.5,
                'genres': ['Sci-Fi'],
              }
            ]),
            200,
            headers: {'content-type': 'application/json'},
          );
        }
        if (request.url.path.contains('/media/movie/999')) {
          return http.Response(
            jsonEncode({
              'tmdbId': 999,
              'title': 'Dune REST',
              'mediaType': 'movie',
              'runtimeMinutes': 166,
              'voteAverage': 8.5,
            }),
            200,
            headers: {'content-type': 'application/json'},
          );
        }
        return http.Response('Not Found', 404);
      });

      final apiClient = ApiClient(client: mockHttpClient);
      final repo = RestMovieRepository(apiClient: apiClient);

      final trending = await repo.getTrendingMedia();
      expect(trending.length, 1);
      expect(trending.first.title, 'Dune REST');

      final details = await repo.getDetails(999, 'movie');
      expect(details.title, 'Dune REST');
      expect(details.isMovie, true);
    });

    test('RestWatchlistRepository appels SOA /films (avoir, encours, vu, favori, note) et /avis', () async {
      final savedFilms = <Map<String, dynamic>>[];
      final savedAvis = <Map<String, dynamic>>[];

      final mockHttpClient = MockClient((request) async {
        final path = request.url.path;
        if (request.method == 'GET' && path.endsWith('/films')) {
          final statut = request.url.queryParameters['statut'];
          final favori = request.url.queryParameters['favori'];
          var result = List<Map<String, dynamic>>.from(savedFilms);
          if (statut != null) {
            result = result.where((f) => f['statut'] == statut).toList();
          }
          if (favori == 'true') {
            result = result.where((f) => f['favori'] == true).toList();
          }
          return http.Response(
            jsonEncode(result),
            200,
            headers: {'content-type': 'application/json; charset=utf-8'},
          );
        }
        if (request.method == 'POST' && path.endsWith('/films')) {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          final existingIdx = savedFilms.indexWhere(
            (f) => f['tmdbId'] == body['tmdbId'] && f['mediaType'] == body['mediaType'],
          );
          if (existingIdx >= 0) {
            savedFilms[existingIdx] = {...savedFilms[existingIdx], ...body};
            return http.Response(
              jsonEncode(savedFilms[existingIdx]),
              201,
              headers: {'content-type': 'application/json; charset=utf-8'},
            );
          }
          final created = {'id': savedFilms.length + 1, ...body};
          savedFilms.add(created);
          return http.Response(
            jsonEncode(created),
            201,
            headers: {'content-type': 'application/json; charset=utf-8'},
          );
        }
        if (request.method == 'PUT' && path.contains('/films/')) {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          final id = int.parse(path.split('/').last);
          final idx = savedFilms.indexWhere((f) => f['id'] == id);
          if (idx >= 0) {
            savedFilms[idx] = body;
            return http.Response(
              jsonEncode(body),
              200,
              headers: {'content-type': 'application/json; charset=utf-8'},
            );
          }
        }
        if (request.method == 'POST' && path.endsWith('/avis')) {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          savedAvis.add(body);
          return http.Response(
            jsonEncode({'id': savedAvis.length, ...body}),
            200,
            headers: {'content-type': 'application/json; charset=utf-8'},
          );
        }
        return http.Response('Not Found', 404);
      });

      final apiClient = ApiClient(client: mockHttpClient);
      apiClient.setAuthToken('firebase_test_token');
      final repo = RestWatchlistRepository(apiClient: apiClient);

      const movie = Movie(
        tmdbId: 27205,
        title: 'Inception',
        overview: 'Film de rêve',
        posterPath: '/poster.jpg',
        voteAverage: 8.4,
      );

      await repo.addToWatchlist(movie);
      expect((await repo.getWatchlist()).length, 1);

      await repo.addToWatching(movie);
      expect((await repo.getWatching()).length, 1);
      expect((await repo.getWatchlist()).isEmpty, true);

      await repo.markAsWatched(movie, personalRating: 9.5);
      final watched = await repo.getWatchedHistory();
      expect(watched.length, 1);
      expect(watched.first.personalRating, 9.5);
      expect(savedAvis.length, 1);
      expect(savedAvis.first['note'], 9.5);

      await repo.toggleFavorite(movie);
      expect((await repo.getFavorites()).length, 1);
    });
  });
}
