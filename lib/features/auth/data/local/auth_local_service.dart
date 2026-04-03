import 'package:shared_preferences/shared_preferences.dart';
import 'package:story_app/features/auth/data/models/login_response.dart';

class AuthLocalService {
  static const _keyUserId = 'auth_user_id';
  static const _keyName = 'auth_name';
  static const _keyToken = 'auth_token';

  Future<void> saveLoginResult(LoginResult loginResult) async {
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.setString(_keyUserId, loginResult.userId),
      prefs.setString(_keyName, loginResult.name),
      prefs.setString(_keyToken, loginResult.token),
    ]);
  }

  Future<LoginResult?> getLoginResult() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_keyUserId);
    final name = prefs.getString(_keyName);
    final token = prefs.getString(_keyToken);

    if (userId == null || name == null || token == null) {
      return null;
    }

    return LoginResult(userId: userId, name: name, token: token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyToken);
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> clearLoginResult() async {
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.remove(_keyUserId),
      prefs.remove(_keyName),
      prefs.remove(_keyToken),
    ]);
  }
}
