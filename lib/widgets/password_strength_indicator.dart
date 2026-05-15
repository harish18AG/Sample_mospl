/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final String password;
  const PasswordStrengthIndicator({super.key, required this.password});

  int get score {
    var value = 0;
    if (password.length >= 8) value++;
    if (RegExp(r'[A-Z]').hasMatch(password)) value++;
    if (RegExp(r'[0-9]').hasMatch(password)) value++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(password)) value++;
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final labels = ['Weak', 'Weak', 'Fair', 'Good', 'Strong'];
    final colors = [Colors.red, Colors.red, Colors.orange, AppColors.gold, Colors.green];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ClipRRect(borderRadius: BorderRadius.circular(99), child: LinearProgressIndicator(value: score / 4, minHeight: 8, color: colors[score], backgroundColor: Colors.brown.shade100)),
      const SizedBox(height: 4),
      Text('Password strength: ${labels[score]}'),
    ]);
  }
}
