
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/theme.dart';

class Themeprovider extends ChangeNotifier {

  ThemeData _themeData = lightMode;

  bool isDarkMode = false;

  ThemeData get themeData => _themeData;

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();

    isDarkMode = prefs.getBool('dark') ?? false;

    _themeData = isDarkMode ? darkMode : lightMode;

    notifyListeners(); // for those who are watching
  }

  Future<void> savetheme() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('dark', isDarkMode);
  }

  void trigger() {
    isDarkMode = !isDarkMode;

    _themeData = isDarkMode ? darkMode : lightMode;

    savetheme();

    notifyListeners();
  }
}
