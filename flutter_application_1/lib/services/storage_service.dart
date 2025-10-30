import 'package:shared_preferences/shared_preferences.dart';
import 'interfaces/storage_service.dart';

class SharedPreferencesService implements BaseStorageService {
  SharedPreferences? _prefs;

  @override
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  @override
  Future<void> clear() async {
    await _prefs?.clear();
  }

  @override
  Future<void> setString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  @override
  Future<String?> getString(String key) async {
    return _prefs?.getString(key);
  }

  @override
  Future<void> setBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  @override
  Future<bool?> getBool(String key) async {
    return _prefs?.getBool(key);
  }

  @override
  Future<void> setInt(String key, int value) async {
    await _prefs?.setInt(key, value);
  }

  @override
  Future<int?> getInt(String key) async {
    return _prefs?.getInt(key);
  }

  @override
  Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }
}
