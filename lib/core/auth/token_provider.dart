import 'package:firebase_auth/firebase_auth.dart';

class TokenProvider {
  final _auth = FirebaseAuth.instance;

  Future<String?> getIdToken() async {
    final u = _auth.currentUser ?? await _auth.signInAnonymously().then((c) => c.user);
    return u?.getIdToken();
  }
}
