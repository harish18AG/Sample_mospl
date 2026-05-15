/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import '../../core/utils/validators.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/luxury_widgets.dart';
import '../../widgets/password_strength_indicator.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final password = TextEditingController();
  final confirm = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  void initState() { super.initState(); password.addListener(() => setState(() {})); }
  @override
  void dispose() { password.dispose(); confirm.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => LuxuryScaffold(title: 'Reset Password', child: Form(key: formKey, child: ListView(padding: const EdgeInsets.all(20), children: [
    AppTextField(controller: password, label: 'New password', icon: Icons.lock_reset_outlined, obscure: true, validator: Validators.password),
    const SizedBox(height: 8),
    PasswordStrengthIndicator(password: password.text),
    const SizedBox(height: 12),
    AppTextField(controller: confirm, label: 'Confirm password', icon: Icons.verified_outlined, obscure: true, validator: (v) => v == password.text ? null : 'Passwords do not match'),
    const SizedBox(height: 16),
    GoldButton(label: 'Continue to sign in', onPressed: () { if (formKey.currentState!.validate()) Navigator.pushReplacementNamed(context, '/signin'); }),
  ])));
}
