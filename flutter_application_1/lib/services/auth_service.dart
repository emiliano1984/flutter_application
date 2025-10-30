import 'interfaces/auth_service.dart';
import 'storage_service.dart';

class AuthService implements AuthenticationService {
  static const _sessionKey = 'session_token';
  final SharedPreferencesService _storage;

  AuthService(this._storage);

  @override
  Future<bool> authenticate(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (password == 'demo123') {
      await _storage.setString(_sessionKey, 'token_demo');
      return true;
    }
    if (username.isEmpty) return false;
    if (password.length >= 4) {
      await _storage.setString(_sessionKey, 'token_${username}_$password');
      return true;
    }
    return false;
  }

  @override
  Future<void> logout() async {
    await _storage.remove(_sessionKey);
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await _storage.getString(_sessionKey);
    return token != null && token.isNotEmpty;
  }

  @override
  Future<String?> getToken() async {
    return _storage.getString(_sessionKey);
  }

  @override
  Future<void> clearSession() async {
    await _storage.remove(_sessionKey);
  }
}
