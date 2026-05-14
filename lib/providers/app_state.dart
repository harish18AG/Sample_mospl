import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class AppState extends ChangeNotifier {
  AppState({ApiService? apiService}) : _apiService = apiService ?? ApiService();
  final ApiService _apiService;

  ThemeMode themeMode = ThemeMode.light;
  bool biometricEnabled = true;
  bool aiRecommendationsEnabled = true;
  final List<Product> cart = [];
  final List<Product> wishlist = [];
  List<Product> products = [];
  List<Product> recommended = [];
  String? error;
  bool loading = false;

  Future<void> bootstrap() async {
    loading = true;
    notifyListeners();
    try {
      products = await _apiService.fetchProducts();
      recommended = await _apiService.recommendations('demo-user');
      error = null;
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void toggleTheme() {
    themeMode = themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void addToCart(Product product) {
    cart.add(product);
    notifyListeners();
  }

  void toggleWishlist(Product product) {
    wishlist.any((item) => item.id == product.id)
        ? wishlist.removeWhere((item) => item.id == product.id)
        : wishlist.add(product);
    notifyListeners();
  }
}
