import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:worknest/component/btn.dart';
import 'package:worknest/component/loading.dart';
import 'package:worknest/providers/clientcount.dart';

import '../../component/appbar_common.dart';
import '../../component/client_listile.dart';
import '../../component/client_textfield.dart';

class ClientsScreen extends StatefulWidget {
  ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  Future<void> save() async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) return;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('clients')
          .add({
            'name': name.text.trim(),
            'email': email.text.trim(),
            'phone': phone.text.trim(),
            'notes': notes.text.trim(),
            'createdAt': FieldValue.serverTimestamp(),
          });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Client Data is saved."),
          duration: Duration(milliseconds: 2000),
        ),
      );
    } catch (e) {
      print('FIRESTORE ERROR: $e');
    }
  }

  Future<void> get() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final data = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('clients')
        .get();
    print(data);
  }

  void clear() {
    name.clear();
    email.clear();
    phone.clear();
    notes.clear();
  }

  final name = TextEditingController();

  final email = TextEditingController();

  final phone = TextEditingController();

  final notes = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    name.dispose();
    email.dispose();
    phone.dispose();
    notes.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarCommon(
        txt: "Client",
        ontap: () {
          showModalBottomSheet(
            context: context,
            builder: (builder) {
              return Column(
                children: [
                  Text(
                    "Add Client",
                    style: TextStyle(fontSize: 25, fontWeight: .bold),
                  ),
                  ClientTextfield(txt: "Client Name", ic: 1, cont: name),
                  ClientTextfield(txt: "Email Address", ic: 2, cont: email),

                  ClientTextfield(
                    txt: "Phone Number (optional)",
                    ic: 2,
                    cont: phone,
                  ),
                  ClientTextfield(txt: "Notes (optional)", ic: 2, cont: notes),

                  Btn(
                    txt: 'Save',
                    onPress: () async {
                      await save();
                      clear();
                      if (mounted) {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(fontWeight: .bold, fontSize: 17),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .collection('clients')
            .snapshots(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Loading();
          }

          if (snapshot.hasError) {
            return Text('Something went wrong');
          }

          final clients = snapshot.data!.docs;

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;

            context.read<Clientcount>().setClient(clients.length);
          });

          return ListView.builder(
            itemCount: clients.length,
            itemBuilder: (context, index) {
              final client = clients[index].data();
              final clientId = clients[index].id;

              return ClientListile(
                txt: Text(client['name'],style: TextStyle(fontWeight: .bold),),
                email: client['email'],
                onpre: () async {
                  final uid = FirebaseAuth.instance.currentUser!.uid;

                  await FirebaseFirestore.instance
                      .collection('users')
                      .doc(uid)
                      .collection('clients')
                      .doc(clientId)
                      .delete();
                },
              );
            },
          );
        },
      ),
      // Column(
      //       //   children: [
      //       //     Expanded(
      //       //       child: ClientListile(
      //       //         txt: "Client",
      //       //         email: "Helo@",
      //       //
      //       //       ),
      //       //     ),
      //       //
      //       //     // ClientSearch(),
      //       //     //
      //       //     // Center(child: Text(data[0])),
      //       //   ],
      //       // ),dy:
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: Colors.blue,
      //   elevation: 0,
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadiusGeometry.circular(50),
      //   ),
      //   onPressed: () {
      //     showModalBottomSheet(
      //
      //       context: context,
      //       builder: (builder) {
      //         return Column(
      //           children: [
      //             Text(
      //               "Add Client",
      //               style: TextStyle(fontSize: 25, fontWeight: .bold),
      //             ),
      //             ClientTextfield(txt: "Client Name", ic: 1, cont: name),
      //             ClientTextfield(txt: "Email Address", ic: 2, cont: phone),
      //             ClientTextfield(
      //               txt: "Phone Number (optional)",
      //               ic: 2,
      //               cont: email,
      //             ),
      //             ClientTextfield(txt: "Notes (optional)", ic: 2, cont: notes),
      //             Btn(
      //               txt: "Save Client",
      //               onPress: () {
      //                 setState(() {});
      //                 Navigator.pop(context);
      //               },
      //             ),
      //             TextButton(
      //               onPressed: () {
      //                 Navigator.pop(context);
      //               },
      //               child: Text(
      //                 "Cancel",
      //                 style: TextStyle(
      //                   color: Colors.black,
      //                   fontWeight: .bold,
      //                   fontSize: 17,
      //                 ),
      //               ),
      //             ),
      //             // ElevatedButton(
      //             //   style: ButtonStyle(
      //             //     backgroundColor: WidgetStatePropertyAll(
      //             //       Theme.of(context).colorScheme.primary,
      //             //     ),
      //             //   ),
      //             //   onPressed: () {
      //             //     setState(() {});
      //             //     Navigator.pop(context);
      //             //   },
      //             //   child: Text("Save Client"),
      //             // ),
      //           ],
      //         );
      //       },
      //     );
      //   },
      //   child: Icon(Icons.add, color: Colors.white),
      // ),
    );
  }
}
