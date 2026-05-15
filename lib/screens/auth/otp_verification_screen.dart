/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import '../../widgets/luxury_widgets.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});
  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final otp = TextEditingController();
  @override
  void dispose() { otp.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => LuxuryScaffold(title: 'OTP Verification', child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Verify your MOSPL account', style: Theme.of(context).textTheme.headlineMedium),
    const SizedBox(height: 12),
    const Text('Enter the 6-digit OTP sent to your mobile/email. This UI is ready for Firebase phone auth or custom OTP integration.'),
    const SizedBox(height: 20),
    TextField(controller: otp, keyboardType: TextInputType.number, maxLength: 6, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium, decoration: const InputDecoration(counterText: '', hintText: '000000')),
    const SizedBox(height: 16),
    GoldButton(label: 'Verify OTP', onPressed: () => Navigator.pushReplacementNamed(context, '/home')),
    TextButton(onPressed: () {}, child: const Text('Resend OTP')),
  ]));
}
