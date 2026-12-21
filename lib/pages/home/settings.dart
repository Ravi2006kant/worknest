import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/themeprovider.dart';
import '../auth/login_screen.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          "Settings",
          style: TextStyle(fontWeight: .bold, fontSize: 25),
        ),
      ),
      body: Column(
        mainAxisAlignment: .spaceBetween,
        children: [
          // ClientListile(txt: "John Wick",),
          // Container(
          //   color: Colors.grey,
          //   child: ListTile(
          //     leading: CircleAvatar(child: Icon(Icons.email,color: Colors.white,),),
          //     title: Text(FirebaseAuth.instance.currentUser!.email.toString()),
          //   ),
          // ),
          Center(
            child: ListTile(
              leading: Text(
                "Dark Mode",
                style: TextStyle(fontWeight: .bold, fontSize: 17),
              ),
              trailing: CupertinoSwitch(
                value: context.watch<Themeprovider>().isDarkMode,
                onChanged: (value) {
                  context.read<Themeprovider>().trigger();
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.red),
              ),
              onPressed: () {
                FirebaseAuth.instance.signOut();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return LoginScreen();
                    },
                  ),
                );
              },
              child: Text(
                "Log Out",
                style: TextStyle(color: Colors.white, fontWeight: .bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
