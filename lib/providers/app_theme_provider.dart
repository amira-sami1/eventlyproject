import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppThemeProvider extends ChangeNotifier {
  ThemeMode appTheme = ThemeMode.light;

  AppThemeProvider() {
    loadTheme();
  }

  void changeTheme(ThemeMode newTheme) async {
    if (appTheme == newTheme) return;

    appTheme = newTheme;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'theme', newTheme == ThemeMode.dark ? 'dark' : 'light');
  }

  bool isDarkMode() {
    return appTheme == ThemeMode.dark;
  }

  Future<void> loadTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedTheme = prefs.getString('theme');

    if (savedTheme != null) {
      appTheme = savedTheme == 'dark' ? ThemeMode.dark : ThemeMode.light;
    } else {
      appTheme = ThemeMode.light;
    }
    notifyListeners();
  }
}
