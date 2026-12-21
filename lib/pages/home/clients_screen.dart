import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:worknest/component/addclient.dart';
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


  Future<void> get() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final data = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('clients')
        .get();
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
              return Addclient(
                name: name,
                email: email,
                notes: notes,
                phone: phone,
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
              Future<void> delet() async {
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
                phone: client['phone'] ?? "Not Provided",
                notes: client['notes'] ?? "No Notes",
                onpre: delet,
                onUpdate: (data) async {
                  final uid = FirebaseAuth.instance.currentUser!.uid;

                  await FirebaseFirestore.instance
                      .collection('users')
                      .doc(uid)
                      .collection('clients')
                      .doc(clientId)
                      .update(data);
                },
              );
            },
          );
        },
      ),
    );
  }
}
