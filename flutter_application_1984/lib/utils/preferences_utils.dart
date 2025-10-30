import 'package:shared_preferences/shared_preferences.dart';

class PreferencesUtils {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Métodos para el login
  static Future<void> saveUserLogin(String username) async {
    await _prefs.setString('username', username);
    await _prefs.setBool('isLoggedIn', true);
  }

  // Remember me helpers
  static Future<void> saveRememberedUsername(String username) async {
    await _prefs.setString('remembered_username', username);
  }

  static String getRememberedUsername() {
    return _prefs.getString('remembered_username') ?? '';
  }

  static Future<void> saveRememberMe(bool value) async {
    await _prefs.setBool('remember_me', value);
  }

  static bool isRememberMe() {
    return _prefs.getBool('remember_me') ?? false;
  }

  static bool isUserLoggedIn() {
    return _prefs.getBool('isLoggedIn') ?? false;
  }

  static String getUsername() {
    return _prefs.getString('username') ?? '';
  }

  static Future<void> logout() async {
    await _prefs.setBool('isLoggedIn', false);
  }

  // Métodos para guardar datos del formulario
  static Future<void> saveFormData(String name, String email, String phone) async {
    await _prefs.setString('name', name);
    await _prefs.setString('email', email);
    await _prefs.setString('phone', phone);
  }

  static Map<String, String> getFormData() {
    return {
      'name': _prefs.getString('name') ?? '',
      'email': _prefs.getString('email') ?? '',
      'phone': _prefs.getString('phone') ?? '',
    };
  }

  // Avatar path
  static Future<void> saveAvatarPath(String path) async {
    await _prefs.setString('avatar_path', path);
  }

  static String getAvatarPath() {
    return _prefs.getString('avatar_path') ?? '';
  }

  static Future<void> removeAvatarPath() async {
    await _prefs.remove('avatar_path');
  }
}