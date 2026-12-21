
import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Invoicecount extends ChangeNotifier {
  int invoice_count = 0;

  Future<void> getInvoiceCount() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    final snapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('invoices')
        .get();

    invoice_count = snapshot.docs.length;

    notifyListeners();
  }

  void setInvoice(int count) {
    invoice_count = count;
    notifyListeners();
  }
}
