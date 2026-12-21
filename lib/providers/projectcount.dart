
import 'package:worknest/model/import.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Projectcount extends ChangeNotifier {
  int project_count = 0;

  Future<void> getProjectCount() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    final snapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('projects')
        .get();

    project_count = snapshot.docs.length;

    notifyListeners();
  }

  void setProject(int count) {
    project_count = count;
    notifyListeners();
  }
}
