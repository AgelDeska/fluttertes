import 'package:shared_preferences/shared_preferences.dart';

class SessionPreferences {
  static const String _tokenKey = 'auth_token';
  
  final SharedPreferences _prefs;

  SessionPreferences(this._prefs);

  Future<void> saveToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }

  Future<String?> getToken() async {
    return _prefs.getString(_tokenKey);
  }

  Future<void> clearToken() async {
    await _prefs.remove(_tokenKey);
  }

  Future<bool> hasToken() async {
    return _prefs.containsKey(_tokenKey);
  }
}
