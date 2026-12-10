import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:worknest/model/import.dart';

class Clientcount extends ChangeNotifier {
  int _totalClient = 0;
  int get totalClient => _totalClient;

  void setClient(int data) {
    _totalClient = data;
    notifyListeners();
  }
  void getClientCount() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('clients')
        .snapshots()
        .listen((snapshot) {
      _totalClient = snapshot.docs.length;
      notifyListeners();
    });
  }
}
