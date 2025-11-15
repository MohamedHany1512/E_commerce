import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterProvider extends ChangeNotifier {
  bool isLoading = false;
  String? error;
  Map<String, dynamic>? registeredUser;

  Future<void> register(String username, String email, String password) async {
    isLoading = true;
    error = null;
    notifyListeners();

    final url = Uri.parse("https://fakestoreapi.com/users");
    print("🔄 Sending register request to: $url");
    print("📤 Request body: {username: $username, email: $email, password: $password}");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "email": email,
          "password": password,
        }),
      );

      print("📥 Response status: ${response.statusCode}");
      print("📥 Response body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        registeredUser = jsonDecode(response.body);
        print("✅ Registration successful: $registeredUser");
      } else {
        error = "Registration failed: ${response.statusCode}";
        print("❌ Registration failed with status: ${response.statusCode}");
      }
    } catch (e) {
      error = "Error: $e";
      print("⚠️ Exception occurred: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}
