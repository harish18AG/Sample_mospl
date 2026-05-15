/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/foundation.dart';
import '../services/admin_service.dart';

class AdminProvider extends ChangeNotifier {
  final AdminService _service;
  bool isAdmin = false;
  Map<String, num> analytics = {'orders': 0, 'revenue': 0};
  AdminProvider(this._service);
  Future<void> check(String uid) async { isAdmin = await _service.isAdmin(uid); notifyListeners(); }
  Future<void> loadAnalytics() async { analytics = await _service.analytics(); notifyListeners(); }
}
