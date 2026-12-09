import 'package:flutter/material.dart';

class AppbarCommon extends StatelessWidget implements PreferredSizeWidget {
  const AppbarCommon({
    super.key,
    required this.txt,
    required this.ontap,

  });

  final String txt;
  final VoidCallback ontap;


  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(56),
      child: AppBar(
        title: Text(
          txt,
          style: const TextStyle(fontSize: 25,fontWeight: FontWeight.bold),
        ),
        centerTitle: false,

        actions: [


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: IconButton(
                  style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Color(0xFF2563EA)),

                ),
              onPressed: ontap,
              icon: const Icon(Icons.add,color: Colors.white,),
            ),
          ) ,
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}