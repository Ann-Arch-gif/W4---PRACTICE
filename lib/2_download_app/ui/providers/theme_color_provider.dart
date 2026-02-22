import 'package:flutter/material.dart';

enum ThemeColor {
  blue(color: Color.fromARGB(255, 34, 118, 229)),
  green(color: Color.fromARGB(255, 229, 158, 221)),
  pink(color: Color.fromARGB(255, 156, 202, 8));

  const ThemeColor({required this.color});

  final Color color;
  Color get backgroundColor => color.withAlpha(100);
}

// Keep for backward compatibility
ThemeColor currentThemeColor = ThemeColor.blue;

// ChangeNotifier for theme color (Observer pattern)
class ThemeColorNotifier extends ChangeNotifier {
  ThemeColor _current = ThemeColor.blue;

  ThemeColor get current => _current;

  void setThemeColor(ThemeColor themeColor) {
    _current = themeColor;
    currentThemeColor = themeColor; // sync global
    notifyListeners();
  }
}

// Global instance
final ThemeColorNotifier themeColorNotifier = ThemeColorNotifier();
