import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseApi {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initNotifi() async{
    await _firebaseMessaging.requestPermission();
    final token =await _firebaseMessaging.getAPNSToken();
    print(token);
  }
}