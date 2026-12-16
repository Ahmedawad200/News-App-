import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

/// تخزين محلي:
/// - [SharedPreferences] للإعدادات العادية
/// - [FlutterSecureStorage] للتوكن والبيانات الحساسة
///
/// استدعي `await LocalStorage.init()` في main().
class LocalStorage {
  LocalStorage._();

  static late SharedPreferences _prefs;
  static const _secure = FlutterSecureStorage();

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ---------- عادي ----------
  static Future<bool> setString(String key, String value) => _prefs.setString(key, value);
  static String? getString(String key) => _prefs.getString(key);

  static Future<bool> setBool(String key, bool value) => _prefs.setBool(key, value);
  static bool getBool(String key, {bool defaultValue = false}) =>
      _prefs.getBool(key) ?? defaultValue;

  static Future<bool> setInt(String key, int value) => _prefs.setInt(key, value);
  static int? getInt(String key) => _prefs.getInt(key);

  static Future<bool> setJson(String key, Map<String, dynamic> value) =>
      _prefs.setString(key, jsonEncode(value));

  static Map<String, dynamic>? getJson(String key) {
    final raw = _prefs.getString(key);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  static Future<bool> remove(String key) => _prefs.remove(key);
  static Future<bool> clear() => _prefs.clear();

  // ---------- آمن (Tokens) ----------
  static Future<void> saveToken(String token) =>
      _secure.write(key: AppConstants.tokenKey, value: token);
  static Future<String?> getToken() => _secure.read(key: AppConstants.tokenKey);

  static Future<void> saveRefreshToken(String token) =>
      _secure.write(key: AppConstants.refreshTokenKey, value: token);
  static Future<String?> getRefreshToken() =>
      _secure.read(key: AppConstants.refreshTokenKey);

  static Future<void> clearTokens() async {
    await _secure.delete(key: AppConstants.tokenKey);
    await _secure.delete(key: AppConstants.refreshTokenKey);
  }

  /// تسجيل خروج كامل.
  static Future<void> clearAll() async {
    await _secure.deleteAll();
    await _prefs.clear();
  }
}
