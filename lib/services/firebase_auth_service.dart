/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_runtime.dart';

class FirebaseAuthService {
  final FirebaseAuth? _injectedAuth;
  FirebaseAuthService({FirebaseAuth? auth}) : _injectedAuth = auth;

  FirebaseAuth? get _auth => _injectedAuth ?? FirebaseRuntime.auth;

  Stream<User?> authStateChanges() {
    try {
      return _auth?.authStateChanges() ?? Stream<User?>.value(null);
    } catch (_) {
      return Stream<User?>.value(null);
    }
  }

  Future<UserCredential?> signIn(String email, String password) async {
    try {
      return await _auth?.signInWithEmailAndPassword(email: email, password: password);
    } catch (_) {
      return null;
    }
  }

  Future<UserCredential?> signUp(String email, String password) async {
    try {
      return await _auth?.createUserWithEmailAndPassword(email: email, password: password);
    } catch (_) {
      return null;
    }
  }

  Future<void> forgotPassword(String email) async {
    try {
      await _auth?.sendPasswordResetEmail(email: email);
    } catch (_) {}
  }

  Future<void> signOut() async {
    try {
      await _auth?.signOut();
    } catch (_) {}
  }
}
