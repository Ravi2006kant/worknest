import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    brightness: Brightness.light,
onPrimary: Color(0xFF2563EB).withAlpha(100),
    primary: Color(0xFF2563EB),
onSurface: Colors.black

    //       White:              #FFFFFF
    //       App Background:     #F8FAFC
    //       Dark Text:          #0F172A
    //       Secondary Text:     #64748B
    //       Border:             #E2E8F0
    //       Success Green:      #16A34A
  ),
);
ThemeData darkMode = ThemeData(
  colorScheme: ColorScheme.dark(
    onPrimary: Colors.grey.shade100,
    brightness: Brightness.dark,
    primary: Color(0xFF2563EB),
      onSurface: Colors.white
  ),
);
