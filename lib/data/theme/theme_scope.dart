import 'package:flutter/material.dart';
import 'theme_manager.dart';

class ThemeScope extends InheritedWidget {
  final ThemeManager themeManager;
  
  const ThemeScope({
    super.key,
    required this.themeManager,
    required super.child,
  });
  
  static ThemeManager of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<ThemeScope>();
    assert(result != null, 'No ThemeScope found in context');
    return result!.themeManager;
  }
  
  @override
  bool updateShouldNotify(ThemeScope oldWidget) {
    return themeManager != oldWidget.themeManager;
  }
}