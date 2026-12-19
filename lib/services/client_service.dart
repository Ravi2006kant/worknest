// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
//
// class ClientService {
//   Future<QuerySnapshot<Map<String, dynamic>>> get() async {
//     final user = FirebaseAuth.instance.currentUser;
//     if (user == null) {
//
//     };
//     final data = await FirebaseFirestore.instance
//         .collection('users')
//         .doc(user!.uid)
//         .collection('clients')
//         .get();
// return data;
//   }
// }