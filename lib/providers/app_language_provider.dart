import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguageProvider with ChangeNotifier {
  String appLanguage = 'en';

  AppLanguageProvider() {
    loadLanguage();
  }

  void changeLanguage(String langCode) async {
    appLanguage = langCode;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', langCode);
  }

  Future<void> loadLanguage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    appLanguage = prefs.getString('language') ?? 'en';
    notifyListeners();
  }
}
