import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:story_app/features/auth/data/models/login_response.dart';
import 'package:story_app/features/auth/data/models/register_response.dart';

class AuthService {
  static const _baseUrl = "https://story-api.dicoding.dev/v1";
  static const registerUrl = "$_baseUrl/register";
  static const loginUrl = "$_baseUrl/login";

  Future<RegisterResponse> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(registerUrl),
      body: {"name": name, "email": email, "password": password},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return RegisterResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to register: ${response.statusCode}");
    }
  }

  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(loginUrl),
      body: {"email": email, "password": password},
    );

    if (response.statusCode == 200) {
      return LoginResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to login: ${response.statusCode}");
    }
  }
}
