import 'package:flutter/material.dart';

import '../model/import.dart';

class Loading extends StatelessWidget {
  const Loading({super.key});

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      color: Colors.blue,
    );
  }
}
