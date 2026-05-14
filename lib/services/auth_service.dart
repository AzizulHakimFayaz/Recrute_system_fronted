import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart'; // Import for kIsWeb
import '../models/user_model.dart';

class AuthService {
  // Use localhost for Web, 10.0.2.2 for Android Emulator
  static const String baseUrl = kIsWeb 
      ? 'http://localhost:8081/api/auth' 
      : 'http://10.0.2.2:8081/api/auth';

  Future<User> register({
    required String fullName,
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'full_name': fullName,
          'email': email,
          'password': password,
          'role': role,
        }),
      );

      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200 && decoded['success'] == true) {
        return User.fromJson(decoded['data']);
      } else {
        throw Exception(decoded['message'] ?? 'Failed to register');
      }
    } catch (e) {
      throw Exception('Registration error: ${e.toString()}');
    }
  }

  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200 && decoded['success'] == true) {
        return User.fromJson(decoded['data']);
      } else {
        throw Exception(decoded['message'] ?? 'Failed to login');
      }
    } catch (e) {
      throw Exception('Login error: ${e.toString()}');
    }
  }
}
