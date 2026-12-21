import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:worknest/model/import.dart';
import 'package:worknest/splash_screen.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:month_year_picker/month_year_picker.dart';

import 'home.dart';
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        MonthYearPickerLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      theme: context.watch<Themeprovider>().themeData,
      home: LoginScreen(),
    );
  }
}
