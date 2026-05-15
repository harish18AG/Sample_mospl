/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/luxury_widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final rows = <(String, String)>[('Edit Profile','/edit-profile'),('Change Password','/change-password'),('Manage Addresses','/addresses'),('Payment Methods','/payment-methods'),('Notifications','/notifications'),('Wishlist','/wishlist'),('Orders History','/my-orders'),('Privacy & Security','/privacy-security'),('Help & Support','/help'),('About MOSPL','/about-mospl'),('Language Selection','/language-selection'),('Jenny AI Settings','/jenny-ai-settings'),('Logout','/welcome')];
    return LuxuryScaffold(title: 'Settings', child: ListView(padding: const EdgeInsets.all(16), children: [
      SwitchListTile(value: settings.darkMode, onChanged: settings.toggleDarkMode, title: const Text('Dark Mode')), 
      ...rows.map((r) => Card(child: ListTile(title: Text(r.$1), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.pushNamed(context, r.$2)))),
    ]));
  }
}
