import 'package:flutter/material.dart';


import '../theme/theme.dart';

class Themeprovider extends ChangeNotifier {
//   void savetheme() async {
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setBool('dark', isDarkMode);
//   }
//
// void gettheme() async {
//     final prefs = await SharedPreferences.getInstance();
//     isDarkMode = prefs.getBool('dark') ?? false;
//     isDarkMode ? _themeData = darkMode : _themeData = lightMode;
//   }

  ThemeData _themeData = lightMode;

  ThemeData get themeData => _themeData;

  bool isDarkMode = false; //light

  void trigger() {
    isDarkMode = !isDarkMode;
    _themeData = isDarkMode ? darkMode : lightMode;
    // savetheme();
    notifyListeners();
  }
}
