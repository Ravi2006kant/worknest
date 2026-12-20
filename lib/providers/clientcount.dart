
import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:worknest/model/import.dart';

class Clientcount extends ChangeNotifier {
  int _totalClient = 0;

  int get totalClient => _totalClient;

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _subscription;

  void setClient(int data) {
    if (_totalClient == data) return;

    _totalClient = data;
    notifyListeners();
  }

  void getClientCount() {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) return;

    _subscription?.cancel();

    _subscription = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('clients')
        .snapshots()
        .listen((snapshot) {
      setClient(snapshot.docs.length);
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
