import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeViewmodel extends ChangeNotifier {
  bool isDark = false;

  ThemeViewmodel() {
    loadTheme();
  }

  ThemeMode get themeMode =>
      isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme(bool value) async {
    isDark = value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isDark", isDark);

    notifyListeners();
  }

  void loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDark = prefs.getBool("isDark") ?? false;
    notifyListeners();
  }
}