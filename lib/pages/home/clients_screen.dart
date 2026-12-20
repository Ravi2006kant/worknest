import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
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
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusGeometry.only(
                    topLeft: .circular(25),
                    topRight: .circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Text(
                      "Add Client",
                      style: TextStyle(fontSize: 25, fontWeight: .bold),
                    ),
                    SizedBox(height: 10),
                    ClientTextfield(txt: "Client Name", ic: 1, cont: name),
                    ClientTextfield(txt: "Email Address", ic: 2, cont: email),

                    ClientTextfield(
                      txt: "Phone Number (optional)",
                      ic: 3,
                      cont: phone,
                    ),
                    ClientTextfield(
                      txt: "Notes (optional)",
                      ic: 4,
                      cont: notes,
                    ),
                    SizedBox(height: 15),
                    Btn(
                      txt: 'Save',
                      onPress: () async {
                        if (name.text.trim().isEmpty ||
                            email.text.trim().isEmpty) {
                          showModalBottomSheet(
                            context: context,
                            builder: (context) => SizedBox(
                              height: 100,
                              width: double.infinity,
                              child: Center(child: Text("Please Fill the fields")),
                            ),
                          );

                          return;
                        }
                        await save();
                        clear();
                        if (mounted) {
                          Navigator.pop(context);
                        }
                      },
                    ),
                    TextButton(
                      onPressed: () {
                        clear();
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Cancel",
                        style: TextStyle(fontWeight: .bold, fontSize: 17),
                      ),
                    ),
                  ],
                ),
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

          final clientCount = context.read<Clientcount>();

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;

            clientCount.setClient(clients.length);
          });

          if (clients.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_outline, size: 65, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    "No Clients Yet",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Add your first client to get started.",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: clients.length,
            itemBuilder: (context, index) {
              final client = clients[index].data();
              final clientId = clients[index].id;
              Future<void> delet()async{
                final uid = FirebaseAuth.instance.currentUser!.uid;

                await FirebaseFirestore.instance
                    .collection('users')
                    .doc(uid)
                    .collection('clients')
                    .doc(clientId)
                    .delete();

              }

              return ClientListile(
                txt: client['name'],
                email: client['email'],
                phone: client['phone']?? "Not Provided",
                notes: client['notes']?? "No Notes",
                onpre: delet,
              );

            },
          );
        },
      ),
    );
  }
}
