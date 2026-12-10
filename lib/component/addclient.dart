// import 'package:flutter/material.dart';
//
// import '../model/import.dart';
// import 'client_textfield.dart';
//
// class Addclient extends StatelessWidget {
//   const Addclient({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           "Add Client",
//           style: TextStyle(fontSize: 25, fontWeight: .bold),
//         ),
//         ClientTextfield(txt: "Client Name", ic: 1, cont: name),
//         ClientTextfield(txt: "Email Address", ic: 2, cont: email),
//
//         ClientTextfield(
//           txt: "Phone Number (optional)",
//           ic: 2,
//           cont: phone,
//         ),
//         ClientTextfield(txt: "Notes (optional)", ic: 2, cont: notes),
//
//         Btn(
//           txt: 'Save',
//           onPress: () async {
//             await save();
//             clear();
//             if (mounted) {
//               Navigator.pop(context);
//             }
//           },
//         ),
//         TextButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           child: Text(
//             "Cancel",
//             style: TextStyle(fontWeight: .bold, fontSize: 17),
//           ),
//         ),
//       ],
//     );
//   }
// }
