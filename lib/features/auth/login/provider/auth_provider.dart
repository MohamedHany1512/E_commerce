import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _token;
  String? _error;

  bool get isLoading => _isLoading;
  String? get token => _token;
  String? get error => _error;

  Future<void> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final url = Uri.parse("https://fakestoreapi.com/auth/login");
    final body = {"username": email, "password": password};

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        _token = data['token'];
     
      } else {
        _error = "❌ Username or Password is incorrect";
      }
    } catch (e) {
      _error = "⚠ Exception: $e";
    }

    _isLoading = false;
    notifyListeners();
  }
}
