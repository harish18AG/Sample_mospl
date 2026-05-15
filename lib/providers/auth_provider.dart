/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/firebase_auth_service.dart';

class MosplAuthProvider extends ChangeNotifier {
  final FirebaseAuthService _authService;
  UserModel? user;
  bool loading = false;
  bool rememberMe = true;
  MosplAuthProvider(this._authService);
  Future<bool> signIn(String email, String password) async { loading = true; notifyListeners(); final cred = await _authService.signIn(email, password); user = cred?.user == null ? null : UserModel(uid: cred!.user!.uid, fullName: cred.user!.displayName ?? 'MOSPL Customer', email: email, mobile: ''); loading = false; notifyListeners(); return user != null; }
  Future<bool> signUp(String name, String email, String mobile, String password) async { loading = true; notifyListeners(); final cred = await _authService.signUp(email, password); user = cred?.user == null ? UserModel(uid: 'demo', fullName: name, email: email, mobile: mobile) : UserModel(uid: cred!.user!.uid, fullName: name, email: email, mobile: mobile); loading = false; notifyListeners(); return true; }
  Future<void> forgotPassword(String email) => _authService.forgotPassword(email);
  Future<void> logout() async { await _authService.signOut(); user = null; notifyListeners(); }
}
