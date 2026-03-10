import 'package:flutter/material.dart';
import '../models/landmark.dart';
import '../services/api_service.dart';
import '../database/database_helper.dart';

enum LoadState { idle, loading, success, error }

class LandmarkProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final DatabaseHelper _db = DatabaseHelper.instance;

  List<Landmark> _landmarks = [];
  List<Landmark> _filteredLandmarks = [];
  List<Landmark> _favorites = [];
  String _searchQuery = '';
  String _selectedCategory = 'All';
  LoadState _loadState = LoadState.idle;
  String _errorMessage = '';
  bool _isFromCache = false;

  List<Landmark> get landmarks =>
      _filteredLandmarks.isEmpty &&
          _searchQuery.isEmpty &&
          _selectedCategory == 'All'
          ? _landmarks
          : _filteredLandmarks;

  List<Landmark> get favorites => _favorites;
  LoadState get loadState => _loadState;
  String get errorMessage => _errorMessage;
  bool get isFromCache => _isFromCache;
  String get selectedCategory => _selectedCategory;

  List<String> get categories {
    final cats = _landmarks.map((l) => l.category).toSet().toList();
    cats.sort();
    return ['All', ...cats];
  }

  Future<void> loadLandmarks({bool forceRefresh = false}) async {
    _loadState = LoadState.loading;
    notifyListeners();

    try {
      final apiData = await _apiService.fetchLandmarks();
      await _db.clearAndReinsert(apiData);
      _landmarks = apiData;
      _isFromCache = false;
      _loadState = LoadState.success;
    } catch (e) {
      final cached = await _db.getAllLandmarks();
      if (cached.isNotEmpty) {
        _landmarks = cached;
        _isFromCache = true;
        _loadState = LoadState.success;
      } else {
        _errorMessage = 'No internet connection and no cached data available.';
        _loadState = LoadState.error;
      }
    }

    _applyFilters();
    await _loadFavorites();
    notifyListeners();
  }

  Future<void> _loadFavorites() async {
    _favorites = await _db.getFavoriteLandmarks();
  }

  void search(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    List<Landmark> result = List.from(_landmarks);

    if (_selectedCategory != 'All') {
      result = result.where((l) => l.category == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result
          .where((l) =>
      l.name.toLowerCase().contains(q) ||
          l.city.toLowerCase().contains(q) ||
          l.country.toLowerCase().contains(q) ||
          l.category.toLowerCase().contains(q))
          .toList();
    }

    _filteredLandmarks = result;
  }

  Future<void> toggleFavorite(Landmark landmark) async {
    final newVal = !landmark.isFavorite;
    if (landmark.id != null) {
      await _db.updateFavorite(landmark.id!, newVal);
    }
    final index = _landmarks.indexWhere((l) => l.id == landmark.id);
    if (index != -1) {
      _landmarks[index] = _landmarks[index].copyWith(isFavorite: newVal);
    }
    _applyFilters();
    await _loadFavorites();
    notifyListeners();
  }

  bool isFavorite(int? id) {
    return _landmarks.any((l) => l.id == id && l.isFavorite);
  }
}