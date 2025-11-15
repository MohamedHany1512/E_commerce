
import 'dart:convert';

import 'package:ecommerce2/features/Home/widgets/product_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SearchProvider with ChangeNotifier {
  List<Product> _results = [];
  bool _isLoading = false;

  List<Product> get results => _results;
  bool get isLoading => _isLoading;

  /// 🔍 البحث من الـ API
  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      _results = [];
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      final url = Uri.parse("https://fakestoreapi.com/products");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        final products = data.map((e) => Product.fromJson(e)).toList();

        _results = products
            .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      } else {
        _results = [];
      }
    } catch (e) {
      print("Error searching: $e");
      _results = [];
    }

    _isLoading = false;
    notifyListeners();
  }
}