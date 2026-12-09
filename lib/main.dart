
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:worknest/model/import.dart';

import 'firebase_options.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => Themeprovider())],
      child:const App(),
    ),
  );
}

