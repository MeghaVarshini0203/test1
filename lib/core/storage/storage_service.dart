import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static final StorageService instance = StorageService._();
  StorageService._();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get _store {
    final SharedPreferences? prefs = _prefs;
    if (prefs == null) {
      throw StateError('StorageService.init() must be called before use');
    }
    return prefs;
  }

  bool getBool(String key, {bool defaultValue = false}) =>
      _store.getBool(key) ?? defaultValue;

  Future<bool> setBool(String key, bool value) => _store.setBool(key, value);

  String getString(String key, {String defaultValue = ''}) =>
      _store.getString(key) ?? defaultValue;

  Future<bool> setString(String key, String value) =>
      _store.setString(key, value);

  int getInt(String key, {int defaultValue = 0}) =>
      _store.getInt(key) ?? defaultValue;

  Future<bool> setInt(String key, int value) => _store.setInt(key, value);

  double getDouble(String key, {double defaultValue = 0}) =>
      _store.getDouble(key) ?? defaultValue;

  Future<bool> setDouble(String key, double value) =>
      _store.setDouble(key, value);

  List<String> getStringList(String key, {List<String> defaultValue = const <String>[]}) =>
      _store.getStringList(key) ?? defaultValue;

  Future<bool> setStringList(String key, List<String> value) =>
      _store.setStringList(key, value);

  Map<String, dynamic> getJson(String key, {Map<String, dynamic> defaultValue = const <String, dynamic>{}}) {
    final String raw = getString(key);
    if (raw.isEmpty) return Map<String, dynamic>.from(defaultValue);
    try {
      final dynamic decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {
      return Map<String, dynamic>.from(defaultValue);
    }
    return Map<String, dynamic>.from(defaultValue);
  }

  Future<bool> setJson(String key, Map<String, dynamic> value) =>
      _store.setString(key, jsonEncode(value));

  List<Map<String, dynamic>> getJsonList(String key) {
    final String raw = getString(key);
    if (raw.isEmpty) return <Map<String, dynamic>>[];
    try {
      final dynamic decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map>()
            .map((Map e) => Map<String, dynamic>.from(e))
            .toList();
      }
    } catch (_) {
      return <Map<String, dynamic>>[];
    }
    return <Map<String, dynamic>>[];
  }

  Future<bool> setJsonList(String key, List<Map<String, dynamic>> value) =>
      _store.setString(key, jsonEncode(value));

  Future<bool> remove(String key) => _store.remove(key);

  Future<bool> clearAll() => _store.clear();
}
