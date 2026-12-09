import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:worknest/model/import.dart';
import 'package:worknest/splash_screen.dart';


import 'home.dart';
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: context.watch<Themeprovider>().themeData,
      home: SplashScreen(),
    );
  }
}
