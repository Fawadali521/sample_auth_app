// ignore_for_file: constant_identifier_names, non_constant_identifier_names

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static SharedPreferences? _preferences;

  ///
  /// List of const keys
  ///

  static const String ONBOARDINGKEY = 'onboarding';
  static const String ACCESS_TOKEN_KEY = 'access_token';

  ///
  /// Setters and getters
  ///
  //! onboarding key
  String get ONBOARDING => _getFromDisk(ONBOARDINGKEY) ?? '';
  set ONBOARDING(String value) => _saveToDisk(ONBOARDINGKEY, value);
  //! access token key
  String get ACCESS_TOKEN => _getFromDisk(ACCESS_TOKEN_KEY) ?? '';
  set ACCESS_TOKEN(String value) => _saveToDisk(ACCESS_TOKEN_KEY, value);

  ///
  ///initializing instance
  ///
  init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  dynamic _getFromDisk(String key) {
    var value = _preferences!.get(key);
    return value;
  }

  void _saveToDisk<T>(String key, T? content) {
    if (content is String) {
      _preferences!.setString(key, content);
    }
    if (content is bool) {
      _preferences!.setBool(key, content);
    }
    if (content is int) {
      _preferences!.setInt(key, content);
    }
    if (content is double) {
      _preferences!.setDouble(key, content);
    }
    if (content is List<String>) {
      _preferences!.setStringList(key, content);
    }

    if (content == null) {
      _preferences!.remove(key);
    }
  }
}
