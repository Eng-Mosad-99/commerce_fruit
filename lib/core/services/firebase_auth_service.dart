import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  // Add your Firebase authentication methods here
  Future<User> createUserWithEmailAndPassword(String email, String password) async {
    try {
  final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: email,
    password: password,
  );
  return credential.user!;
} on FirebaseAuthException catch (e) {
  if (e.code == 'weak-password') {
    // print('The password provided is too weak.');
    throw Exception('The password provided is too weak.');
  } else if (e.code == 'email-already-in-use') {
    // print('The account already exists for that email.');
    throw Exception('The account already exists for that email.');
  }
} catch (e) {
  // print(e);
  throw Exception('An error occurred while creating the user.');
}

  }}