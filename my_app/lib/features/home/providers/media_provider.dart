import 'package:flutter/material.dart';
import '../../../models/media_item.dart';
import '../../../models/movie.dart';
import '../../../models/tv_show.dart';
import '../../../repositories/movie_repository.dart';

class MediaProvider extends ChangeNotifier {
  final MovieRepository movieRepository;

  List<MediaItem> _trending = [];
  List<Movie> _popularMovies = [];
  List<TvShow> _popularTvShows = [];
  List<Movie> _topRatedMovies = [];

  bool _isLoading = false;
  String? _errorMessage;

  MediaProvider({required this.movieRepository});

  List<MediaItem> get trending => _trending;
  List<Movie> get popularMovies => _popularMovies;
  List<TvShow> get popularTvShows => _popularTvShows;
  List<Movie> get topRatedMovies => _topRatedMovies;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  MediaItem? get heroTrendingItem => _trending.isNotEmpty ? _trending.first : null;

  Future<void> loadHomeData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        movieRepository.getTrendingMedia(),
        movieRepository.getPopularMovies(),
        movieRepository.getPopularTvShows(),
        movieRepository.getTopRatedMovies(),
      ]);

      _trending = results[0];
      _popularMovies = results[1] as List<Movie>;
      _popularTvShows = results[2] as List<TvShow>;
      _topRatedMovies = results[3] as List<Movie>;
    } catch (e) {
      _errorMessage = 'Impossible de charger les données : ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
