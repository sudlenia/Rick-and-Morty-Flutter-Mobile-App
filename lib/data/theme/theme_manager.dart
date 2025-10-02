import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeManager extends ValueNotifier<ThemeMode> {
  static const String _themeKey = 'app_theme';
  
  ThemeManager() : super(ThemeMode.light) {
    _loadTheme();
  }
  
  Future<void> _loadTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeIndex = prefs.getInt(_themeKey) ?? 0;
      value = ThemeMode.values[themeIndex];
    } catch (e) {
      value = ThemeMode.light;
    }
  }
  
  Future<void> toggleTheme() async {
    value = value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, value.index);
  }
  
  bool get isDarkMode => value == ThemeMode.dark;
}