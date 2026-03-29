import 'package:flutter/material.dart';
import 'package:story_app/data/api/http_service.dart';
import 'package:story_app/data/local/auth_service.dart';
import 'package:story_app/data/model/auth/login_response.dart';
import 'package:story_app/data/model/auth/register_response.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;
  final HttpService _httpService;

  AuthProvider(this._authService, {HttpService? httpService})
    : _httpService = httpService ?? HttpService();

  bool isRegisterLoading = false;
  bool isLoginLoading = false;
  bool isLoggedIn = false;
  String? errorMessage;
  String? successMessage;
  LoginResult? loginResult;

  Future<RegisterResponse?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    isRegisterLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    try {
      final response = await _httpService.register(
        name: name,
        email: email,
        password: password,
      );
      successMessage = response.message;
      return response;
    } catch (e) {
      errorMessage = e.toString();
      return null;
    } finally {
      isRegisterLoading = false;
      notifyListeners();
    }
  }

  Future<LoginResponse?> login({
    required String email,
    required String password,
  }) async {
    isLoginLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    try {
      final response = await _httpService.login(
        email: email,
        password: password,
      );
      await _authService.saveLoginResult(response.loginResult);

      loginResult = response.loginResult;
      isLoggedIn = true;
      successMessage = response.message;
      return response;
    } catch (e) {
      errorMessage = e.toString();
      return null;
    } finally {
      isLoginLoading = false;
      notifyListeners();
    }
  }

  Future<void> checkLoginStatus() async {
    loginResult = await _authService.getLoginResult();
    isLoggedIn = loginResult != null;
    notifyListeners();
  }

  Future<void> logout() async {
    await _authService.clearLoginResult();
    isLoggedIn = false;
    loginResult = null;
    successMessage = null;
    errorMessage = null;
    notifyListeners();
  }

  void clearMessages() {
    successMessage = null;
    errorMessage = null;
    notifyListeners();
  }
}
