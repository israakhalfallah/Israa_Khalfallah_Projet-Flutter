import 'package:flutter/material.dart';
import '../../../models/media_item.dart';
import '../../../repositories/movie_repository.dart';

class SearchProvider extends ChangeNotifier {
  final MovieRepository movieRepository;

  String _query = '';
  String _selectedFilter = 'all'; // 'all', 'movie', 'tv'
  List<MediaItem> _results = [];
  bool _isLoading = false;
  String? _errorMessage;

  SearchProvider({required this.movieRepository});

  String get query => _query;
  String get selectedFilter => _selectedFilter;
  List<MediaItem> get results => _results;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasSearched => _query.trim().isNotEmpty;

  void setFilter(String filter) {
    if (_selectedFilter != filter) {
      _selectedFilter = filter;
      if (_query.trim().isNotEmpty) {
        search(_query);
      } else {
        notifyListeners();
      }
    }
  }

  Future<void> search(String query) async {
    _query = query;
    if (_query.trim().isEmpty) {
      _results = [];
      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final items = await movieRepository.search(
        _query,
        mediaType: _selectedFilter == 'all' ? null : _selectedFilter,
      );
      _results = items;
    } catch (e) {
      _errorMessage = 'Erreur lors de la recherche : ${e.toString()}';
      _results = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clear() {
    _query = '';
    _results = [];
    _isLoading = false;
    _errorMessage = null;
    notifyListeners();
  }
}
