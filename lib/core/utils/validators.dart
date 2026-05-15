/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

class Validators {
  static String? requiredText(String? value, {String label = 'This field'}) => value == null || value.trim().isEmpty ? '$label is required' : null;

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Email is required';
    final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text);
    return valid ? null : 'Enter a valid email';
  }

  static String? mobile(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Mobile number is required';
    return RegExp(r'^[6-9]\d{9}$').hasMatch(text) ? null : 'Enter a valid 10-digit Indian mobile number';
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.length < 8) return 'Use at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(text)) return 'Add one uppercase letter';
    if (!RegExp(r'[0-9]').hasMatch(text)) return 'Add one number';
    return null;
  }
}
