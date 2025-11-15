import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../widgets/product_model.dart';

class ProductsProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  final List<Product> _favorites = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  List<Product> get filteredProducts => _filteredProducts;
  List<Product> get favorites => _favorites;
  bool get isLoading => _isLoading;
List<String> get categories {
  return _products.map((e) => e.category).toSet().toList();
}

  /// جلب كل المنتجات
  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse("https://fakestoreapi.com/products");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        _products = data.map((item) => Product.fromJson(item)).toList();
        _filteredProducts = _products;
      } else {
        throw Exception("Failed to load products ❌: ${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    }

    _isLoading = false;
    notifyListeners();
  }

  /// فلترة حسب الكاتيجوري
  void filterByCategory(String category) {
    _filteredProducts =
        _products.where((p) => p.category == category).toList();
    notifyListeners();
  }

  /// عرض الكل
  void resetFilter() {
    _filteredProducts = _products;
    notifyListeners();
  }

  /// إضافة / إزالة من المفضلة
  void toggleFavorite(Product product) {
    if (_favorites.contains(product)) {
      _favorites.remove(product);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }

  bool isFavorite(Product product) {
    return _favorites.contains(product);
  }

  
}
