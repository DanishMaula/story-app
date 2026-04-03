import 'package:flutter/material.dart';
import 'package:story_app/features/auth/data/local/auth_local_service.dart';
import 'package:story_app/features/auth/data/models/login_response.dart';
import 'package:story_app/features/auth/data/models/register_response.dart';
import 'package:story_app/features/auth/data/remote/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthLocalService _authLocalService;
  final AuthService _authService;

  AuthProvider(this._authLocalService, {AuthService? authService})
    : _authService = authService ?? AuthService();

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
      final response = await _authService.register(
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
      final response = await _authService.login(
        email: email,
        password: password,
      );
      await _authLocalService.saveLoginResult(response.loginResult);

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
    loginResult = await _authLocalService.getLoginResult();
    isLoggedIn = loginResult != null;
    notifyListeners();
  }

  Future<void> logout() async {
    await _authLocalService.clearLoginResult();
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
