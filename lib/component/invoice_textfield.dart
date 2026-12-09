import 'package:flutter/material.dart';

class InvoiceTextfield extends StatelessWidget {
  InvoiceTextfield({
    super.key,
    required this.txt,
    required this.ic,
    required this.cont,
    required this.ico,

  });
  String txt;
IconData ico;
  int ic;
  final cont;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: TextFormField(
        controller: cont,
        decoration: InputDecoration(
          hintText: txt ,

        suffixIcon: Icon(ico),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
