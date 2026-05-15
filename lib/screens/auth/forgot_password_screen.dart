/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/utils/validators.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/luxury_widgets.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final email = TextEditingController();
  @override
  void dispose() { email.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => LuxuryScaffold(title: 'Forgot Password', child: Form(key: formKey, child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Recover your MOSPL account', style: Theme.of(context).textTheme.headlineMedium),
    const SizedBox(height: 16),
    AppTextField(controller: email, label: 'Registered email', icon: Icons.email_outlined, validator: Validators.email),
    const SizedBox(height: 16),
    GoldButton(label: 'Send reset email', onPressed: () async { if (formKey.currentState!.validate()) { await context.read<MosplAuthProvider>().forgotPassword(email.text.trim()); if (context.mounted) Navigator.pushNamed(context, '/reset-password'); } }),
  ])));
}
