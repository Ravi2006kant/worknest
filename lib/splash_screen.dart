import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:worknest/home.dart';
import 'package:worknest/model/import.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void checkAuthStatus() {
    final user = FirebaseAuth.instance.currentUser;
print(user);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      if (user == null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => Home()),
        );
      }
    });
  }

  void checkTheme()async{
final prefs = await SharedPreferences.getInstance();
final helo = prefs.getBool('dark');

  }

  @override
  void initState() {
    super.initState();
    checkAuthStatus();
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Column(
        children: [
          CircleAvatar(),
          Text("Work Nest", style: TextStyle(color: Colors.blue)),

          CircularProgressIndicator(),
        ],
      ),
    );
  }
}
