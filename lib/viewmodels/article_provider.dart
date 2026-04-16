import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/api_service.dart';

class ArticleProvider with ChangeNotifier {
  List<Article> _articles = [];
  List<Article> _favorites = [];

  bool isLoading = false;
  String error = "";

  List<Article> get articles => _articles;
  List<Article> get favorites => _favorites;

  final ApiService apiService = ApiService();

  Future<void> fetchArticles() async {
    try {
      isLoading = true;
      error = "";
      notifyListeners();

      _articles = await apiService.fetchArticles();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      error = "Không thể tải dữ liệu!";
      notifyListeners();
    }
  }

  void toggleFavorite(Article article) {
    if (_favorites.contains(article)) {
      _favorites.remove(article);
    } else {
      _favorites.add(article);
    }
    notifyListeners();
  }

  bool isFavorite(Article article) {
    return _favorites.contains(article);
  }
}