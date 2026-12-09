import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;




  Future<UserCredential> register(String email, String password) async {
  final take = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  print(take);
  return take;
  }

  Future<UserCredential> login(String email, String password) async {
  final take = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  print(take);
return take;

  }

  Future<void> forgetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }
}
