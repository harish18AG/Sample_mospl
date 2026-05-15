/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/foundation.dart';

class SettingsProvider extends ChangeNotifier {
  bool darkMode = false;
  String language = 'English';
  bool jennySuggestions = true;
  void toggleDarkMode(bool value) { darkMode = value; notifyListeners(); }
  void setLanguage(String value) { language = value; notifyListeners(); }
  void toggleJenny(bool value) { jennySuggestions = value; notifyListeners(); }
}
