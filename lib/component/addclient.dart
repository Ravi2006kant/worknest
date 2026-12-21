import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../model/import.dart';
import 'client_textfield.dart';

class Addclient extends StatelessWidget {
  Addclient({
    super.key,
    required this.name,
    required this.email,
    required this.notes,
    required this.phone,
  });
  TextEditingController name;
  TextEditingController email;
  TextEditingController phone;
  TextEditingController notes;
  Future<void> save({String? clientId}) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) return;

      final clientData = {
        'name': name.text.trim(),
        'email': email.text.trim(),
        'phone': phone.text.trim(),
        'notes': notes.text.trim(),
      };

      final clientsRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('clients');

      if (clientId == null) {
        // Create new client
        await clientsRef.add({
          ...clientData,
          'createdAt': FieldValue.serverTimestamp(),
        });
      } else {
        // Update existing client
        await clientsRef.doc(clientId).update(clientData);
      }
    } catch (e) {
      debugPrint('FIRESTORE ERROR: $e');
    }
  }

  void clear() {
    name.clear();
    email.clear();
    phone.clear();
    notes.clear();
  }

  @override
  Widget build(BuildContext context) {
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
          Text("Add Client", style: TextStyle(fontSize: 25, fontWeight: .bold)),
          SizedBox(height: 10),
          ClientTextfield(txt: "Client Name", ic: 1, cont: name),
          ClientTextfield(txt: "Email Address", ic: 2, cont: email),

          ClientTextfield(txt: "Phone Number (optional)", ic: 3, cont: phone),
          ClientTextfield(txt: "Notes (optional)", ic: 4, cont: notes),
          SizedBox(height: 15),
          Btn(
            txt: 'Save',
            onPress: () async {
              if (name.text.trim().isEmpty || email.text.trim().isEmpty) {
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

              Navigator.pop(context);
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
  }
}
