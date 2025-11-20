import 'dart:async';

// import 'package:awra_games/app/app.locator.dart';
// import 'package:awra_games/services/theme_controller_service.dart';
import 'package:awra_agent/constants/app_strings.dart';
import 'package:awra_agent/models/admin.dart';
// import 'package:awra_agent/models/user.dart';
import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

// import 'package:places/app/locator.dart';

// import 'auth_service.dart';

// final AuthService _authService = locator<AuthService>();

// final ThemeControllerService _themeController =
//     locator<ThemeControllerService>();

class SharedPreferencesService {
  SharedPreferences? _prefs;

  Future<void> init() async {
    // Get the SharedPreferences instance and assign it to our instance.
    _prefs ??= await SharedPreferences.getInstance();
    if (_prefs != null) {
      await initData();
    }
  }

  Future<void> initData() async {
    _username = await load(AppString.username, '');
  }

  Future<bool> reset() async {
    final result =
        await _prefs!.remove(AppString.username) &&
        await _prefs!.remove(AppString.branchname);
    return result;
  }

  Future<void> saveUserPrefs(Admin user) async {
    await setUsername(user.name);
    // setPhotoUrl(user.photoUrl);
  }

  Future<T> load<T>(String key, T defaultValue) async {
    try {
      if (_prefs != null) {
        if (defaultValue is String) {
          final String? result = _prefs!.getString(key);
          if (result == null) return defaultValue;
          return result as T;
        }
        if (defaultValue is int) {
          final int? result = _prefs!.getInt(key);
          if (result == null) return defaultValue;
          return result as T;
        }
        if (defaultValue is ThemeMode) {
          final int? result = _prefs!.getInt(key);
          if (result == null) return defaultValue;
          final ThemeMode themeMode =
              result == 1 ? ThemeMode.light : ThemeMode.dark;
          return themeMode as T;
        }
        if (defaultValue is Locale) {
          final int? result = _prefs!.getInt(key);
          if (result == null) return defaultValue;
          final Locale locale =
              result == 0 ? const Locale('en') : const Locale('am');
          return locale as T;
        }
        if (defaultValue is List<String>) {
          final List<String>? result = _prefs!.getStringList(key);
          if (result == null) return defaultValue;
          return result as T;
        }
        if (defaultValue is bool) {
          final bool? result = _prefs!.getBool(key);
          if (result == null) return defaultValue;
          return result as T;
        }
      }
    } catch (e) {
      debugPrint('SharedPrefs load ERROR');
      debugPrint(' Error message ...... : $e');
      debugPrint(' key .......... : $key');
      debugPrint(' defaultValue ....... : $defaultValue');
      // If something goes wrong we return the default value.
      return defaultValue;
    }

    // If we did not have a type converter, we return the default value.
    return defaultValue;
  }

  Future<void> save<T>(String key, T value) async {
    try {
      if (_prefs != null) {
        if (value is String) {
          await _prefs!.setString(key, value);
        }
        if (value is int) {
          await _prefs!.setInt(key, value);
        }
        if (value is ThemeMode) {
          await _prefs!.setInt(key, value == ThemeMode.light ? 1 : 2);
        }
        if (value is Locale) {
          await _prefs!.setInt(key, value == const Locale('en') ? 0 : 1);
        }
        if (value is List<String>) {
          await _prefs!.setStringList(key, value);
        }
        if (value is bool) {
          await _prefs!.setBool(key, value);
        }
      }
    } catch (e) {
      debugPrint('SharedPrefs save ERROR');
      debugPrint(' Error message ...... : $e');
      debugPrint(' key .......... : $key');
      debugPrint(' Value ....... : $value');
    }
  }

  String? _username;
  String? get username => _username;
  Future<void> setUsername(String? value) async {
    if (value == null) return;
    _username = value;
    await save(AppString.username, value);
  }
}
